From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mpdscribble service
Date: Mon, 04 Sep 2017 13:05:27 +0000
Message-ID: <23660.rc136818288@nixpkgs.nixlore.dev>
In-Reply-To: <23660.rc105164710@nixpkgs.nixlore.dev>
References: <23660@nixpkgs.nixlore.dev> <23660.rc105164710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23660#discussion_r136818288
X-GitHub-Login: matthiasbeyer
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

The amount is variable. mpdscribble stores scrobble data (about 5 lines of text, in human readable format) for each track played when it is not able to reach out to the last.fm servers... normally during network outage or when without internet connection. I'd opt for `/run` then.
