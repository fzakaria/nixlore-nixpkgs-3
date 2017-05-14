From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: atril: init at 1.19.0
Date: Sun, 14 May 2017 13:33:04 +0000
Message-ID: <25765.rc116381090@nixpkgs.nixlore.dev>
In-Reply-To: <25765.rc116379437@nixpkgs.nixlore.dev>
References: <25765@nixpkgs.nixlore.dev> <25765.rc116379437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25765#discussion_r116381090
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/atril/default.nix b/pkgs/desktops/mate/atril/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  configureFlags = [ "--disable-caja" ];
> +  
> +  meta = {
> +    description = "Atril is a simple multi-page document viewer for the MATE desktop";
> +    homepage = "http://mate-desktop.org";
> +    license = with stdenv.lib.licenses; [ gpl2 ];
> +    platforms = stdenv.lib.platforms.unix;
> +  };

`with` does not make much sense in that case. Please just use `license = stdenv.lib.licenses.gpl2;`.
