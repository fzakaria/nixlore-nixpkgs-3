From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Sun, 28 Jul 2019 17:26:59 +0000
Message-ID: <65397.rc308010593@nixpkgs.nixlore.dev>
In-Reply-To: <65397.r267515402@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.r267515402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r308010593
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -340,6 +340,7 @@
>        cockroachdb = 313;
>        zoneminder = 314;
>        paperless = 315;
> +      sympa = 316;

I don't think sympa needs to be added here. Just create a user with `isSystemUser = true` and it will get some free UID. If you want to go wild, you can try systemd's `DynamicUser` ;)
