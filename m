From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk applications error
Date: Sun, 26 Jun 2016 16:34:55 +0000
Message-ID: <16490.c228609808@nixpkgs.nixlore.dev>
In-Reply-To: <16490@nixpkgs.nixlore.dev>
References: <16490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16490#issuecomment-228609808
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I had this line `export GDK_PIXBUF_MODULE_FILE=$(echo ${pkgs.librsvg}/lib/gdk-pixbuf-2.0/*/loaders.cache)` that was supposed to "enable" svg icons.
It worked for a while, then something had changed. 
Now it should be `export GDK_PIXBUF_MODULE_FILE=$(echo ${pkgs.librsvg.out}/lib/gdk-pixbuf-2.0/*/loaders.cache)`
