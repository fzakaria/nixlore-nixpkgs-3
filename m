From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fail2ban: 0.10.5 -> 0.11.1
Date: Mon, 02 Dec 2019 07:11:45 +0000
Message-ID: <67931.rc352444923@nixpkgs.nixlore.dev>
In-Reply-To: <67931.r325043970@nixpkgs.nixlore.dev>
References: <67931@nixpkgs.nixlore.dev> <67931.r325043970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67931#discussion_r352444923
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fail2ban/0_10.nix b/pkgs/tools/security/fail2ban/0_10.nix
> @@ -0,0 +1,7 @@
> +{ callPackage, ... } @ args:
> +
> +callPackage ./. (args // {
> +  version = "0.10.4";
> +  rev     = "version";

this works on your machine because you already have something with this sha256 fetched, but "version" is not the right rev
