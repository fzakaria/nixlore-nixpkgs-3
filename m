From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 15:32:51 +0000
Message-ID: <80931.rc383954475@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc383945723@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc383945723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r383954475
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/smartdns/default.nix b/pkgs/tools/networking/smartdns/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  buildInputs = [ openssl ];
> +
> +  patches = [
> +    (fetchpatch {
> +      url =
> +        "https://git.archlinux.org/svntogit/community.git/plain/trunk/systemd.patch?h=packages/smartdns";

> And also about `StartLimitBurst` and `StartLimitIntervalSec` belonging to [`Unit` section](https://www.freedesktop.org/software/systemd/man/systemd.unit.html#StartLimitIntervalSec=interval), not [`Service` section](https://www.freedesktop.org/software/systemd/man/systemd.service.html).

It has been addressed in the patch from Arch Linux. Anyway, I will report.
