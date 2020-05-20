From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash: No suitable backend for sqlite save files
Date: Wed, 20 May 2020 16:15:26 +0000
Message-ID: <57445.c631576682@nixpkgs.nixlore.dev>
In-Reply-To: <57445@nixpkgs.nixlore.dev>
References: <57445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57445#issuecomment-631576682
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a patch that fixes the problem; I ran into it independently yesterday.  If nobody else submits a PR, I'll get setup for that.
```
--- default.nix 2020-05-20 09:13:28.963013780 -0700
+++ /nix/store/lp3xw6fildch606zvqm16nvq0jq14q7d-nixos-20.03.1589.9137f05564e/nixos/pkgs/applications/office/gnucash/default.nix 1969-12-31 16:00:01.000000000 -0800
@@ -65,7 +65,6 @@
       --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share/gsettings-schemas/${pname}-${version}" \
       --prefix XDG_DATA_DIRS : "${hicolor-icon-theme}/share" \
       --prefix PERL5LIB ":" "$PERL5LIB" \
-      --set GNC_DBD_DIR ${libdbiDrivers}/lib/dbd \
       --prefix GIO_EXTRA_MODULES : "${stdenv.lib.getLib dconf}/lib/gio/modules"
   '';
 ```
