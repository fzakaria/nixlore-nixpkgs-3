From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gebaar-libinput: init at 0.0.5
Date: Fri, 06 Dec 2019 19:07:05 +0000
Message-ID: <74896.rc354985725@nixpkgs.nixlore.dev>
In-Reply-To: <74896.patch.435b929d52c1@nixpkgs.nixlore.dev>
References: <74896@nixpkgs.nixlore.dev> <74896.patch.435b929d52c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74896#discussion_r354985725
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2417,6 +2417,8 @@ in
>  
>    evdevremapkeys = callPackage ../tools/inputmethods/evdevremapkeys { };
>  
> +  geebar-libinput = callPackage ../tools/inputmethods/gebaar-libinput { };

See my previous comment

```suggestion
  geebar-libinput = callPackage ../tools/inputmethods/gebaar-libinput {
    stdenv = gcc8Stdenv;
  };
```
