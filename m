From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: sound: warn about changes to defaults
Date: Tue, 11 Sep 2018 17:16:20 +0000
Message-ID: <46490.rc216749828@nixpkgs.nixlore.dev>
In-Reply-To: <46490.rc216441198@nixpkgs.nixlore.dev>
References: <46490@nixpkgs.nixlore.dev> <46490.rc216441198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46490#discussion_r216749828
X-GitHub-Login: oxij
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

I'm open to better suggestions. I don't like being vague like "some commit before 18.03" (which was another option I could come up with) when I can just give the hash (I like doing `git show` on random hashes I see mentioned in random PRs and comments), but I won't argue against writing whatever else you want if that gets the message across.
