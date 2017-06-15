From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik & piwik service: init at 3.0.4
Date: Thu, 15 Jun 2017 17:26:44 +0000
Message-ID: <26073.rc122262324@nixpkgs.nixlore.dev>
In-Reply-To: <26073.rc121554490@nixpkgs.nixlore.dev>
References: <26073@nixpkgs.nixlore.dev> <26073.rc121554490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26073#discussion_r122262324
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -295,6 +295,7 @@
>        aria2 = 277;
>        clickhouse = 278;
>        rslsync = 279;
> +      piwik = 280;

Thanks alot for that explanation, that was very helpful. :)

I decided to remove the static ids and added a small chown+chmod script in the systemd unit that is executed as root and enforces the right ownership and permissions on startup instead. I figured that's much more beneficial to what I wanted to achieve, keeping things private while allowing an occasional but easy restore/move.
