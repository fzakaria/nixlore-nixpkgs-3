From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ansible: Module maven_artifact.py missing dependency
Date: Wed, 24 Aug 2022 08:34:11 +0000
Message-ID: <25869.c1225375901@nixpkgs.nixlore.dev>
In-Reply-To: <25869@nixpkgs.nixlore.dev>
References: <25869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25869#issuecomment-1225375901
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this issue from https://github.com/NixOS/nixpkgs/issues/28171 when faced with the problem that Ansible doesn't seem to see the `boto` or `boto3` libraries, so we get errors when trying to use the [`aws_ec2`](https://docs.ansible.com/ansible/latest/collections/amazon/aws/aws_ec2_inventory.html) inventory, the [`sts_assume_role`](https://docs.ansible.com/ansible/latest/collections/community/aws/sts_assume_role_module.html) module, and the [`ec2`](https://docs.ansible.com/ansible/latest/collections/amazon/aws/ec2_module.html) module.

I was able to work around this by forcing the `PYTHONPATH` to be set in the `ansible` derivation.  Here's something similar to our workaround:

```nix
let
  nixpkgs-stable-src = builtins.fetchTarball {
    # release-21.11 as of 2022-02-14
    url = "https://github.com/NixOS/nixpkgs/archive/30d3d79b7d3607d56546dd2a6b49e156ba0ec634.tar.gz";
    sha256 = "0x5j9q1vi00c6kavnjlrwl3yy1xs60c34pkygm49dld2sgws7n0a";
  };

  pkgsStable = import nixpkgs-stable-src { };

  ourPythonPackagesForAnsible = pkgsStable.python39Packages.override
    (oldAttrs: {
      overrides = pkgsStable.lib.composeManyExtensions [
        (oldAttrs.overrides or (_: _: { }))
        (pfinal: pprev: {
          ansible = pprev.ansible.overridePythonAttrs (old: {
            propagatedBuildInputs = (old.propagatedBuildInputs or [ ]) ++ [ pfinal.boto pfinal.boto3 ];
            makeWrapperArgs = (old.makeWrapperArgs or []) ++ [ "--prefix PYTHONPATH : $PYTHONPATH" ];
          });
        })
      ];
    });

  # Note that we are using `ansible` here, and not `ansible-core`, since it doesn't appear that `ansible-core` has support
  # by default for the AWS-related modules and inventories.
  ourAnsible =
    (ourPythonPackagesForAnsible.toPythonApplication ourPythonPackagesForAnsible.ansible);
in
ourAnsible
```

I'm not very familiar with Python or Ansible, but I got the idea for this from `apache-airflow`, which seems to be doing something similar:

https://github.com/NixOS/nixpkgs/blob/f7b03e45821aa6427e46f5973aae4753b2f2255d/pkgs/development/python-modules/apache-airflow/default.nix#L212-L215

Also note that this is using 21.11.  I'm not sure if anything would need to be changed for a more recent Nixpkgs.
