From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-torrent: init; nix-prefetch-script: add nix-prefetch-torrent
Date: Thu, 31 Dec 2026 21:02:16 +0000
Message-ID: <601444.rc5112720740@nixpkgs.nixlore.dev>
In-Reply-To: <601444.patch.582444f8c13e@nixpkgs.nixlore.dev>
References: <601444@nixpkgs.nixlore.dev> <601444.patch.582444f8c13e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601444#discussion_r5112720740
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231210216.O79MjaitmYiyBpM5Km_v3FzjO12ASUkXBTKQ9sgwQAY@z>

> diff --git a/pkgs/build-support/fetchtorrent/nix-prefetch-torrent b/pkgs/build-support/fetchtorrent/nix-prefetch-torrent
> @@ -0,0 +1,279 @@
> [...]
> +			chmod +x "$finish_script"
> +
> +			transmission-cli \
> +				--port "$port" \
> +				--portmap \
> +				--finish "$finish_script" \
> +				--download-dir "$torrent_download" \
> +				"$torrent_URI" >&2 || true

`|| true` is hiding errors here, we probably want to have the finish script create a marker file for `torrent_finish` and check for it here instead. I tried with a junk `.torrent` file and it's printing a hash that changes every run
