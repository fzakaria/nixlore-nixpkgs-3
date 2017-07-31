From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postage: init at 3.2.17 & add NixOS module
Date: Mon, 31 Jul 2017 22:06:43 +0000
Message-ID: <27796.rc130475315@nixpkgs.nixlore.dev>
In-Reply-To: <27796.rc130466347@nixpkgs.nixlore.dev>
References: <27796@nixpkgs.nixlore.dev> <27796.rc130466347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27796#discussion_r130475315
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -297,6 +297,7 @@
>        clickhouse = 278;
>        rslsync = 279;
>        minio = 280;
> +      postage = 281;

Because of predictability. I maintain multiple systems and I think it would help if the `/var/lib/postage` directory is always owned by the same uid/gid. It will also help with backups/restores or copies between systems if the directories have the same uid/gid.

What would be the advantage of a dynamic uid/gid?
