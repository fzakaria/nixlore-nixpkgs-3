From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtspim: init at 722
Date: Sun, 08 Dec 2019 16:13:44 +0000
Message-ID: <74999.rc355197127@nixpkgs.nixlore.dev>
In-Reply-To: <74999.patch.9a2f52e0ef8b@nixpkgs.nixlore.dev>
References: <74999@nixpkgs.nixlore.dev> <74999.patch.9a2f52e0ef8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74999#discussion_r355197127
X-GitHub-Login: aske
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

@ttuegel is there a better way to make `qhelpgenerator` inside build work than setting these vars?
