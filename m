From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granite: 5.2.1 -> 5.2.2
Date: Thu, 27 Dec 2018 07:22:21 +0000
Message-ID: <52954.rc244096055@nixpkgs.nixlore.dev>
In-Reply-To: <52954.rc244094748@nixpkgs.nixlore.dev>
References: <52954@nixpkgs.nixlore.dev> <52954.rc244094748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52954#discussion_r244096055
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

I would have used `fetchpatch` at https://src.fedoraproject.org/rpms/granite/blob/88405bc33cb50f58cc12f2183fca64f4c2eab5f7/f/02-datetime-clock-format-gsettings.patch but there was an issue with the spelling of `schema_dir` in the post_install script.
