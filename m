From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime3: 3114 -> 3126
Date: Thu, 16 Mar 2017 19:42:38 +0000
Message-ID: <23913.rc106513435@nixpkgs.nixlore.dev>
In-Reply-To: <23913.rc106508953@nixpkgs.nixlore.dev>
References: <23913@nixpkgs.nixlore.dev> <23913.rc106508953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23913#discussion_r106513435
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime3/default.nix b/pkgs/applications/editors/sublime3/default.nix
> @@ -66,6 +66,7 @@ in stdenv.mkDerivation {
>    phases = [ "installPhase" ];
>    installPhase = ''
>      mkdir -p $out/bin
> +    ln -s ${sublime}/sublime_text $out/bin/subl

This is a common alias also found in other upstream packages (Mac OS X).
