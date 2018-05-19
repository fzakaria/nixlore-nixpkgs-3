From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hledger: initial web/api services
Date: Sat, 19 May 2018 22:28:43 +0000
Message-ID: <40777.rc189446284@nixpkgs.nixlore.dev>
In-Reply-To: <40777@nixpkgs.nixlore.dev>
References: <40777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40777#discussion_r189446284
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -307,6 +307,7 @@
>        duplicati = 289;
>        monetdb = 290;
>        restic = 291;
> +      hledger = 292;

Since this service only needs a single file, we don't need fixed uids for it. Please use remove them here so dynamic ids will be allocated when the service is enabled.
