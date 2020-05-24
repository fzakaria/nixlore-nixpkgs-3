From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigal: 2.0 -> 2.1
Date: Sun, 24 May 2020 17:53:50 +0000
Message-ID: <88759.rc429659838@nixpkgs.nixlore.dev>
In-Reply-To: <88759.patch.81fc80a56255@nixpkgs.nixlore.dev>
References: <88759@nixpkgs.nixlore.dev> <88759.patch.81fc80a56255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88759#discussion_r429659838
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sigal/default.nix b/pkgs/applications/misc/sigal/default.nix
> @@ -1,14 +1,16 @@
> [...]
>  
>    src = python3Packages.fetchPypi {
>      inherit version pname;
> -    sha256 = "0ff8hpihbd30xjy155ksfpypjskilqg4zmyavgvpri8jaf1qpv89";
> +    sha256 = "1ddjijpdg0hk8xzqsgnxicivscyh9lz9cxikkxi8yr9hw2wgwjnm";
>    };
>  
> +  disabled = pythonAtLeast "3.6.0";

IIUC you don't need to add `pythonAtLeast` to the arguments:
```suggestion
  disabled = python3Packages.pythonAtLeast "3.6.0";
```
