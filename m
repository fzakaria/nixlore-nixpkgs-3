From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: openstackclient: 1.7.1 -> 3.11.0
Date: Fri, 19 May 2017 11:38:58 +0000
Message-ID: <25898.rc117461578@nixpkgs.nixlore.dev>
In-Reply-To: <25898.rc117307217@nixpkgs.nixlore.dev>
References: <25898@nixpkgs.nixlore.dev> <25898.rc117307217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25898#discussion_r117461578
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/openstack/openstackclient/default.nix b/pkgs/applications/virtualization/openstack/openstackclient/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    inherit pname version;
> +    sha256 = "79fc71a0234f212fc4cccb53b64763be7753e02c1666957a6210b16e8c68c2f6";
> +  };
> +
> +  # We don't have build requires
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [

yes, it would be better... but i get a strange error when I'm doing this:
```
nix-build ./ -A openstackclient  --show-trace
error: while evaluating the attribute ‘propagatedBuildInputs’ of the derivation ‘python-openstackclient-3.11.0’ at /.../nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:56:3:
cannot coerce a function to a string, at /.../nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:56:3
```
I don't know for now why these expressions are not equivalent.
