From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Sun, 28 Jun 2020 10:17:44 +0000
Message-ID: <79370.rc446631152@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc430427492@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc430427492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r446631152
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/device-tree/default.nix b/pkgs/os-specific/linux/device-tree/default.nix
> @@ -1,16 +1,30 @@
> [...]
> +
> +        ${flip (concatMapStringsSep "\n") overlays (o: ''
> +        overlayCompat="$( fdtget -t s ${o.dtboFile} / compatible )"
> +        # overlayCompat in dtbCompat
> +        if [[ "$dtbCompat" =~ "$overlayCompat" ]]; then
> +          echo "Applying overlay ${o.name} to $( basename $dtb )"
> +          mv $dtb{,.in}
> +          fdtoverlay -o "$dtb" -i "$dtb.in" ${o.dtboFile};

Done
