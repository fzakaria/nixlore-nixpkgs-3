From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] real_time_config_quick_scan: init at unstable-2020-01-16
Date: Mon, 03 Aug 2020 18:54:02 +0000
Message-ID: <78998.rc464601159@nixpkgs.nixlore.dev>
In-Reply-To: <78998.patch.f2e529a167c7@nixpkgs.nixlore.dev>
References: <78998@nixpkgs.nixlore.dev> <78998.patch.f2e529a167c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78998#discussion_r464601159
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/real_time_config_quick_scan/default.nix b/pkgs/applications/audio/real_time_config_quick_scan/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    mkdir -p $out/share/doc
> +    # Install Script Files:
> +    # *.pm files
> +    for i in *.pm; do
> +    install -Dm 755 "$i" "$out/share/$i"
> +    done
> +    # Install doc files:
> +    install -D COPYING  "$out/share/doc/COPYING"

This can create a conflict with another package installing the same file. It should go to `$out/share/doc/$name` or something.
