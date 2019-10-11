From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordlicht: init at 0.4.5
Date: Fri, 11 Oct 2019 01:43:58 +0000
Message-ID: <70944.rc333798991@nixpkgs.nixlore.dev>
In-Reply-To: <70944.patch.7afd6249f8f0@nixpkgs.nixlore.dev>
References: <70944@nixpkgs.nixlore.dev> <70944.patch.7afd6249f8f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70944#discussion_r333798991
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/nordlicht/default.nix b/pkgs/tools/video/nordlicht/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +                done
> +                for d in /var/empty/local /usr/lib
> +                do
> +                    substituteInPlace "$f" --replace "$d" ""
> +                done
> +            done
> +        '';
> +        installFlags = [ "DESTDIR=$(out)" "CMAKE_INSTAL_PREFIX=$(out)" ];

these should be unnecessary to specify as well once cmake is a nativeBuildInput
