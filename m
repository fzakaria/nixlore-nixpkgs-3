From: "TrevtheForthDev" <TrevtheForthDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added EnableTextMode Dwarf Fortress for playing CLI
Date: Thu, 09 May 2019 09:25:35 +0000
Message-ID: <61058.rc282406458@nixpkgs.nixlore.dev>
In-Reply-To: <61058.rc282298814@nixpkgs.nixlore.dev>
References: <61058@nixpkgs.nixlore.dev> <61058.rc282298814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61058#discussion_r282406458
X-GitHub-Login: TrevtheForthDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/wrapper/default.nix b/pkgs/games/dwarf-fortress/wrapper/default.nix
> @@ -58,6 +59,10 @@ let
>    '' + lib.optionalString enableTWBT ''
>      substituteInPlace $out/data/init/init.txt \
>        --replace '[PRINT_MODE:2D]' '[PRINT_MODE:TWBT]'
> +  '' + 
> + lib.optionalString enableTextMode ''

Will do that if I add or edit anything again. Text mode was a bit important for me as I can SSH into it from my phone now.
"Pffft. Linux, you say? Grow a beard and enable the ncurses console mode, you GUI ne'er-do-well.

```cp init.txt backup.txt && sed 's/PRINT_MODE:.*\]/PRINT_MODE:TEXT\]/' backup.txt > init.txt```

I tell you true: mortal jaws slack — and maidens' underthings do drop — to see a proper /dev/tty1 fortress, fully realized and wrapped in visual mystery. Stonesense... that will earn you naught but the scorn of men.
"
(Warning, this doesn't work on NixOS as init.txt is read only)
