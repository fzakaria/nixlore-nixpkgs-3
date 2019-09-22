From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sun, 22 Sep 2019 13:40:59 +0000
Message-ID: <69175.rc326901666@nixpkgs.nixlore.dev>
In-Reply-To: <69175.rc326878345@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev> <69175.rc326878345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#discussion_r326901666
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -341,6 +341,7 @@
>        zoneminder = 314;
>        paperless = 315;
>        #mailman = 316;  # removed 2019-08-30
> +      lokinet = 317;

That's a good idea, however I'm not entirely sure how this is going to work, considering that if the uid and gid change, the executable will no longer be able to access the directory.
Perhaps that is already addressed with https://github.com/NixOS/nixpkgs/pull/69175/files#diff-e0f3ba075eda0a25e0e6bb1e8cfd038bR197 and I can change it to dynamic uids and gids now instead?
