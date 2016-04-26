From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin: 45.0.2 -> 46.0
Date: Tue, 26 Apr 2016 15:20:03 +0000
Message-ID: <15008.c214780552@nixpkgs.nixlore.dev>
In-Reply-To: <15008@nixpkgs.nixlore.dev>
References: <15008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15008#issuecomment-214780552
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `gtk2/libmozgtk.so` is used for plugins while `libmozgtk.so` is used for the browser. So we need both GTK+2 and GTK+3. We could compile Firefox from source with only GTK+2 (maybe with `--enable-default-toolkit=cairo-gtk2` or other), but we cannot use firefox-bin without GTK+3.

https://bugzilla.mozilla.org/show_bug.cgi?id=624422
http://hg.mozilla.org/mozilla-central/rev/c838e1e4de5d
