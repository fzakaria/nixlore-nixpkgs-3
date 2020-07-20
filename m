From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtspim: init at 722
Date: Mon, 20 Jul 2020 14:29:41 +0000
Message-ID: <74999.rc457439266@nixpkgs.nixlore.dev>
In-Reply-To: <74999.rc355197127@nixpkgs.nixlore.dev>
References: <74999@nixpkgs.nixlore.dev> <74999.rc355197127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74999#discussion_r457439266
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/spim/default.nix b/pkgs/applications/virtualization/spim/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +      --replace "/usr/lib/qtspim/qtspim.png" "$out/share/qtspim/qtspim.png" \
> +      --replace "/usr/bin/qtspim" "$out/bin/qtspim"
> +  '';
> +
> +  buildPhase = ''
> +    export QT_PLUGIN_PATH="${qtbase.bin}/${qtbase.qtPluginPrefix}"
> +    export QT_QPA_PLATFORM_PLUGIN_PATH="${qtbase.bin}/${qtbase.qtPluginPrefix}/platforms"
> +    make

I'm not sure why setting `QT_PLUGIN_PATH` isn't sufficient, and it should be OK to set these in `preBuild`, but I don't see anything wrong with this.
