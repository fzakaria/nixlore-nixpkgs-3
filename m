From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Strip with --strip-unneeded to reduce binary size.
Date: Mon, 08 Jul 2019 07:04:51 +0000
Message-ID: <64427.c509105380@nixpkgs.nixlore.dev>
In-Reply-To: <64427@nixpkgs.nixlore.dev>
References: <64427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64427#issuecomment-509105380
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I could not find an explanation regarding what `--strip-unneeded` removes in addition to debug symbols (does anyone know?), but the browser still works. It might make sense to consider stripping this way by default for all packages.

Intuitively, it could remove some functions defined in the executable but never used in it. In general, these symbols might be used by some plugins (in case the executable supports plugins). In case of Chromium, I have no idea whether such stripping breaks Widevine (And I try to avoid both Chromium and Widevine so I cannot easily check)
