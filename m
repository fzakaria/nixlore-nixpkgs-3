From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss: fix directory permissions
Date: Tue, 17 Apr 2018 09:16:30 +0000
Message-ID: <39043.rc182005915@nixpkgs.nixlore.dev>
In-Reply-To: <39043.patch.39046e8adcfc@nixpkgs.nixlore.dev>
References: <39043@nixpkgs.nixlore.dev> <39043.patch.39046e8adcfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39043#discussion_r182005915
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
> @@ -520,6 +520,22 @@ let
>            ln -sf "${tt-rss-config}" "${cfg.root}/config.php"
>            chown -R "${cfg.user}" "${cfg.root}"

Shouldn't this line already set the correct user?
