From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] megasync: init at 4.1.1.0
Date: Mon, 24 Jun 2019 14:41:54 +0000
Message-ID: <63690.rc296758400@nixpkgs.nixlore.dev>
In-Reply-To: <63690.rc296755673@nixpkgs.nixlore.dev>
References: <63690@nixpkgs.nixlore.dev> <63690.rc296755673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63690#discussion_r296758400
X-GitHub-Login: michojel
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

Ahh, good catch. "Freeware" != "free": 
https://github.com/meganz/MEGAsync/blob/master/build/templates/MEGAsync/megasync.spec#L5
