From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keepassxc: 2.3.4 -> 2.4.0
Date: Thu, 11 Apr 2019 04:35:49 +0000
Message-ID: <59296.rc274254761@nixpkgs.nixlore.dev>
In-Reply-To: <59296.patch.77ce9098c0ca@nixpkgs.nixlore.dev>
References: <59296@nixpkgs.nixlore.dev> <59296.patch.77ce9098c0ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59296#discussion_r274254761
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -67,8 +69,8 @@ stdenv.mkDerivation rec {
>    doCheck = true;
>    checkPhase = ''
>      export LC_ALL="en_US.UTF-8"
> -    make test ARGS+="-E testgui --output-on-failure"
>    '';
> +    # make test ARGS+="-E testgui --output-on-failure"

You don't have to comment this out. The checkPhase will still be ran.

Just set `doCheck = false;` and add a comment with why it can't be ran.
(that helps with the next person who may want to enable them)
