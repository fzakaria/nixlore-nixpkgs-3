From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchurl: add user agent
Date: Thu, 31 May 2018 20:00:56 +0000
Message-ID: <17757.rc192219523@nixpkgs.nixlore.dev>
In-Reply-To: <17757.patch.f44012ba1053@nixpkgs.nixlore.dev>
References: <17757@nixpkgs.nixlore.dev> <17757.patch.f44012ba1053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17757#discussion_r192219523
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -135,6 +133,8 @@ stdenvNoCC.mkDerivation {
>  
>    impureEnvVars = impureEnvVars ++ netrcImpureEnvVars;
>  
> +  nixpkgsVersion = lib.fileContents ../../../.version;

You might be able to use ~~`lib.version`~~ `lib.release` now?
