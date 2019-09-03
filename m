From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: init at 4.8.5
Date: Tue, 03 Sep 2019 18:24:19 +0000
Message-ID: <67849.rc320414180@nixpkgs.nixlore.dev>
In-Reply-To: <67849.patch.67cbdaed40cf@nixpkgs.nixlore.dev>
References: <67849@nixpkgs.nixlore.dev> <67849.patch.67cbdaed40cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67849#discussion_r320414180
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/filebot/default.nix b/pkgs/applications/video/filebot/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    sha256 = "1c2a97rkv57cvy4arnmw9f3zdvxwb5zfvr9iqgpn9rkda00f2hy8";
> +  };
> +
> +  unpackPhase = ''tar xvf $src'';
> +
> +  nativeBuildInputs = [ makeWrapper autoPatchelfHook
> +                        # The following are lib dependencies for autoPatchelfHook to work.
> +                        stdenv.cc.cc.lib zlib libzen libmediainfo curlWithGnuTls libmms glib ];

These should be buildInputs (runtime dependencies), not nativeBuildInputs (build dependencies).
