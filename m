From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: init at 1.0.35
Date: Mon, 06 Nov 2017 23:51:18 +0000
Message-ID: <31335.rc149238717@nixpkgs.nixlore.dev>
In-Reply-To: <31335.patch.2e55ae468662@nixpkgs.nixlore.dev>
References: <31335@nixpkgs.nixlore.dev> <31335.patch.2e55ae468662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31335#discussion_r149238717
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +      mv $out/opt/Signal $out/libexec
> +      rmdir $out/usr $out/opt
> +
> +      chmod -R g-w $out
> +
> +      # Patch signal
> +      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/libexec/signal-desktop
> +      patchelf --set-rpath ${rpath}:$out/libexec $out/libexec/signal-desktop

Perhaps better to just use one `patchelf` invocation
