From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] tree-wide: nixos: /var/run -> /run
Date: Sun, 16 Dec 2018 14:52:53 +0000
Message-ID: <51918.rc241983678@nixpkgs.nixlore.dev>
In-Reply-To: <51918@nixpkgs.nixlore.dev>
References: <51918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51918#discussion_r241983678
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -111,7 +111,7 @@ rec {
>      mkdir -p /fs/tmp /fs/run /fs/var
>      mount -t tmpfs -o "mode=1777" none /fs/tmp
>      mount -t tmpfs -o "mode=755" none /fs/run
> -    ln -sfn /run /fs/var/run

Have you checked that this works correctly?
