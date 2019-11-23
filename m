From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordlicht: init at 0.4.5
Date: Sat, 23 Nov 2019 14:45:27 +0000
Message-ID: <70944.rc349875507@nixpkgs.nixlore.dev>
In-Reply-To: <70944.rc333798839@nixpkgs.nixlore.dev>
References: <70944@nixpkgs.nixlore.dev> <70944.rc333798839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70944#discussion_r349875507
X-GitHub-Login: c0bw3b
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

Pretty sure help2man belongs to nativeBuildInputs too (only needed to generate man pages at build time)
