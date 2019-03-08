From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Fri, 08 Mar 2019 10:28:30 +0000
Message-ID: <56227.rc263731964@nixpkgs.nixlore.dev>
In-Reply-To: <56227.patch.a043d6af4406@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev> <56227.patch.a043d6af4406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#discussion_r263731964
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -48,4 +69,8 @@ in {
>  
>    inherit options;
>  
> +  imports = [
> +    (mkRenamedOptionModule [ "platform" ] [ "localSystem" "platform" ])
> +  ];

This causes some failures:
```
[~/dev/nixpkgs]$ nix eval -f ./. config
error: The option `platform' is used but not defined.
(use '--show-trace' to show detailed location information)
```
Without this it works.
