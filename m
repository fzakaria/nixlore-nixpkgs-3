From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granite: 5.2.1 -> 5.2.2
Date: Thu, 27 Dec 2018 07:28:47 +0000
Message-ID: <52954.rc244096847@nixpkgs.nixlore.dev>
In-Reply-To: <52954.rc244094748@nixpkgs.nixlore.dev>
References: <52954@nixpkgs.nixlore.dev> <52954.rc244094748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52954#discussion_r244096847
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/granite/default.nix b/pkgs/development/libraries/granite/default.nix
> @@ -1,38 +1,53 @@
> [...]
> +      sha256 = "1bxjgq8wvl1sb79cwhmh9kwawnkkfn7c5q67cyz1fjxmamwyyi85";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/elementary/granite/commit/f1b29f52e3aaf0f5d6bba44c42617da265f679c8.patch";
> +      sha256 = "0cdp9ny6fj1lpcirab641p1qn1rbsvnsaa03hnr6zsdpim96jlvs";
> +    })
> +    # Resolve the circular dependency between granite and the datetime wingpanel indicator
> +    ./02-datetime-clock-format-gsettings.patch

> Just a comment linking to [elementary/granite#242](https://github.com/elementary/granite/pull/242) should add enough context.

Did that :+1:
