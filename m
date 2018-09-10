From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: sound: warn about changes to defaults
Date: Mon, 10 Sep 2018 19:16:30 +0000
Message-ID: <46490.rc216441198@nixpkgs.nixlore.dev>
In-Reply-To: <46490.patch.26934c35f2a1@nixpkgs.nixlore.dev>
References: <46490@nixpkgs.nixlore.dev> <46490.patch.26934c35f2a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46490#discussion_r216441198
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
> @@ -83,7 +83,18 @@ in
> [...]
>  
> -  config = mkIf config.sound.enable {
> +  config = mkMerge [{
> +
> +    warnings = optional (options.sound.enable.highestPrio > 1000) ''
> +      You don't have `sound.enable` explicitly enabled of disabled. It was
> +      enabled by default before a43e33d0e48b2284ac3a2222d7f1965cef66f5e2 and
> +      became disabled by default after e349ccc77febd45abbd14be14f7de123ec4a4da2.

There is no point in including commit hashes in warnings.
