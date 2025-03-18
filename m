From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Tue, 18 Mar 2025 10:45:14 +0000
Message-ID: <67576.rc2000736843@nixpkgs.nixlore.dev>
In-Reply-To: <67576.patch.79e6d159bf96@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev> <67576.patch.79e6d159bf96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#discussion_r2000736843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -135,84 +173,144 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
>        AppKit
>        Cocoa
> -      gtk-mac-integration-gtk2
>      ]
> -    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    ++ lib.optionals stdenv.isLinux [

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isLinux [
```
bad rebase
