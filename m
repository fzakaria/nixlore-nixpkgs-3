From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] megasync: init at 4.1.1.0
Date: Mon, 24 Jun 2019 14:36:34 +0000
Message-ID: <63690.rc296755673@nixpkgs.nixlore.dev>
In-Reply-To: <63690.patch.a2585fff2389@nixpkgs.nixlore.dev>
References: <63690@nixpkgs.nixlore.dev> <63690.patch.a2585fff2389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63690#discussion_r296755673
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +      DESKTOP_DESTDIR="$out" qmake PREFIX="$out" -o Makefile MEGASync.pro CONFIG+=release
> +    popd
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Easy automated syncing between your computers and your MEGA Cloud Drive";
> +    homepage    = https://mega.nz/;
> +    license     = licenses.free;

Is `free` the right license here?
In the [license file](https://github.com/meganz/MEGAsync/blob/master/LICENCE.md) it says:
>1. Subject to the terms of this licence, we grant you a non-transferable, non-exclusive, worldwide, royalty-free licence to access and use the code solely for review purposes.
> 2. You may provide the code to anyone else and publish excerpts of it for the purposes of review and commentary [...]
>3. [...], you are not entitled to use or do anything with the code for any commercial or other purpose, other than review and commentary on it.

I am not sure if we should re-distribute the binary code built from this. Maybe we should label it as `unfree`.
CC @matthewbauer any ideas?
