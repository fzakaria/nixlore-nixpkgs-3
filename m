From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Thu, 26 Nov 2015 00:24:36 +0000
Message-ID: <7701.c159764789@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-159764789
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While compiling `gnome3.bijiben`:

```
Running glib-gettextize... Ignore non-fatal messages.
/nix/store/g5zalvl6018pr0xdwri3jh73cb3yilva-glib-2.46.2-dev/bin/glib-gettextize: line 138: cd: /nix/store/wwhdryaj2807w3w0wzxvr663wv51cahy-glib-2.46.2/share/glib-2.0/gettext: No such file or directory
gettext source directory '/nix/store/wwhdryaj2807w3w0wzxvr663wv51cahy-glib-2.46.2/share/glib-2.0/gettext' doesn't exist
builder for ‘/nix/store/x8wfapdbahp787ir7sjfwsg8h4mid6pa-zeitgeist-0.9.15.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/wl2r112fzl2zylpicndcx5vl526n5phz-bijiben-3.16.1.drv’: 1 dependencies couldn't be built
```

I guess also `glib-gettextize` needs to be patched.
