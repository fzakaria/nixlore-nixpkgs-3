From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 16:37:51 +0000
Message-ID: <54425.rc249517317@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249486562@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249486562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249517317
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sshpubkeys/default.nix b/pkgs/development/python-modules/sshpubkeys/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    ecdsa
> +    cryptography
> +  ];
> +
> +  # ModuleNotFoundError: No module named 'tests'
> +  doCheck = false;

Setting explicitly in the derivation, `PYTHONPATH = ".:$PYTHONPATH";` errors with 
```
Found duplicated packages in closure for dependency 'sshpubkeys':
  sshpubkeys 3.1.0 (/nix/store/2vd539zsgavw0c7vajsy4a18wwp6hcsi-python2.7-sshpubkeys-3.1.0/lib/python2.7/site-packages)
  sshpubkeys 3.1.0 (/build/sshpubkeys-3.1.0)
```
