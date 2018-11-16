From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk/icons: (re)build icon theme caches
Date: Fri, 16 Nov 2018 00:59:07 +0000
Message-ID: <48116.c439244763@nixpkgs.nixlore.dev>
In-Reply-To: <48116@nixpkgs.nixlore.dev>
References: <48116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48116#issuecomment-439244763
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so this adds gtk3 to lots of places where it wasn't needed before. I think we can still use this new module but need to make it optional using the ```-x``` trick:

```
if [ -x $out/bin/gtk-update-icon-cache -a -f $out/share/icons/hicolor/index.theme ]; then
   $out/bin/gtk-update-icon-cache $out/share/icons/hicolor
fi
```

For it to only do this when you already have gtk in your system.
