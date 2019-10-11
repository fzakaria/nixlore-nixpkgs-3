From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordlicht: init at 0.4.5
Date: Fri, 11 Oct 2019 01:42:43 +0000
Message-ID: <70944.rc333798839@nixpkgs.nixlore.dev>
In-Reply-To: <70944.patch.7afd6249f8f0@nixpkgs.nixlore.dev>
References: <70944@nixpkgs.nixlore.dev> <70944.patch.7afd6249f8f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70944#discussion_r333798839
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/nordlicht/default.nix b/pkgs/tools/video/nordlicht/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +        description = "creates colorful barcodes from video files";
> +        src = fetchFromGitHub {
> +            owner  = "nordlicht";
> +            repo   = "nordlicht";
> +            rev    = "7ad3f008afe803037b332822028faed64b1751bd";
> +            sha256 = "14657zfzvq0iki8sn6rq789bgjr7wvvid9y2clfy25bi0a1gvnix";
> +        };
> +        buildInputs = [ cmake ffmpeg popt help2man ];

cmake should be in nativeBuildInputs (isn't needed at runtime)
```suggestion
        nativeBuildInputs = [ cmake ];
        buildInputs = [ ffmpeg popt help2man ];
```
