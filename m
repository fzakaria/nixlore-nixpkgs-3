From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak: Preserve pixbuf path in validate-icon
Date: Sat, 15 Jun 2019 01:24:51 +0000
Message-ID: <63122.c502323520@nixpkgs.nixlore.dev>
In-Reply-To: <63122@nixpkgs.nixlore.dev>
References: <63122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63122#issuecomment-502323520
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The environment will have the correct value since it's already set by the wrapper.

```
$ grep GDK_PIXBUF_MODULE_FILE ./result/libexec/flatpak-validate-icon
export GDK_PIXBUF_MODULE_FILE='/nix/store/n26qkqmargjvb1pd0fdjp9qxh38g1zsr-librsvg-2.44.14/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache'
```
