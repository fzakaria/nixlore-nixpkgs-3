From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: init at 5.3.0
Date: Fri, 23 Sep 2016 17:36:37 +0000
Message-ID: <18868.rc80290547@nixpkgs.nixlore.dev>
In-Reply-To: <18868.rc80235684@nixpkgs.nixlore.dev>
References: <18868@nixpkgs.nixlore.dev> <18868.rc80235684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18868#discussion_r80290547
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enpass/default.nix b/pkgs/tools/security/enpass/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    wrapProgram $out/bin/Enpass \
> +      --set LD_LIBRARY_PATH "${libPath}:$out/lib:$out/plugins/sqldrivers" \
> +      --set QT_PLUGIN_PATH "$out/plugins" \
> +      --set QT_QPA_PLATFORM_PLUGIN_PATH "$out/plugins/platforms" \
> +      --set QT_XKB_CONFIG_ROOT "${xkeyboardconfig}/share/X11/xkb"
> +    '';
> +
> +

looks ok to me now, maybe add yourself as maintainer if you want to increase the chances of getting this merged
