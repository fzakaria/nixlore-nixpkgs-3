From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix #65564
Date: Wed, 04 Sep 2019 01:14:35 +0000
Message-ID: <67968.rc320537731@nixpkgs.nixlore.dev>
In-Reply-To: <67968.patch.b52dfd300709@nixpkgs.nixlore.dev>
References: <67968@nixpkgs.nixlore.dev> <67968.patch.b52dfd300709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67968#discussion_r320537731
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -79,6 +79,17 @@ in stdenv.mkDerivation {
>  
>    patches =
>       optional enableHardening ./hardened.patch
> +     # When hardering is enabled, we cannot use wrapQtApp to ensure that VirtualBoxVM sees

```suggestion
     # When hardening is enabled, we cannot use wrapQtApp to ensure that VirtualBoxVM sees
```
