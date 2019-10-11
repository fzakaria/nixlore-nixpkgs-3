From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordlicht: init at 0.4.5
Date: Fri, 11 Oct 2019 01:43:30 +0000
Message-ID: <70944.rc333798929@nixpkgs.nixlore.dev>
In-Reply-To: <70944.patch.7afd6249f8f0@nixpkgs.nixlore.dev>
References: <70944@nixpkgs.nixlore.dev> <70944.patch.7afd6249f8f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70944#discussion_r333798929
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/nordlicht/default.nix b/pkgs/tools/video/nordlicht/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +        src = fetchFromGitHub {
> +            owner  = "nordlicht";
> +            repo   = "nordlicht";
> +            rev    = "7ad3f008afe803037b332822028faed64b1751bd";
> +            sha256 = "14657zfzvq0iki8sn6rq789bgjr7wvvid9y2clfy25bi0a1gvnix";
> +        };
> +        buildInputs = [ cmake ffmpeg popt help2man ];
> +        configurePhase = ''

most of this should be unnecesary if cmake is listed as a nativeBuildInput, try removing it first
