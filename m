From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mpdscribble service
Date: Thu, 09 Mar 2017 13:42:06 +0000
Message-ID: <23660.rc105164710@nixpkgs.nixlore.dev>
In-Reply-To: <23660.patch.bcb04625a0e8@nixpkgs.nixlore.dev>
References: <23660@nixpkgs.nixlore.dev> <23660.patch.bcb04625a0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23660#discussion_r105164710
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mpdscribble.nix b/nixos/modules/services/misc/mpdscribble.nix
> @@ -0,0 +1,292 @@
> [...]
> +          description = "
> +            Lastfm Password. Attention: This will be stored in the globally
> +            readable /nix/store.
> +          ";
> +        };
> +
> +        journal = mkOption {
> +          default = "/tmp/lastfm-journal.mpdscribble";

Is this journal persistent data? If yes, I would put into `/var` (for example `/var/lib/mpdscribble`). If no, I would put it in `/run/` (if the amount of data stored is small).
