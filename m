From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theme is broken on several tabs of systemsettings5
Date: Sun, 16 Feb 2020 19:10:42 +0000
Message-ID: <79713.c586741553@nixpkgs.nixlore.dev>
In-Reply-To: <79713@nixpkgs.nixlore.dev>
References: <79713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79713#issuecomment-586741553
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…and it looks like we're actually dealing with 2 separate issues here and you were right @peterhoeg - trying to inject a correct path into `QT_PLUGIN_PATHS` silences the error msgs about not being able to find `kcm_kscreen.so`, but the rendering issues persist:
```
QT_PLUGIN_PATH=$(dirname $(nix eval --raw nixpkgs.kscreen)/lib/qt-5*/plugins/kcms/kcm_kscreen.so):${QT_PLUGIN_PATH} kcmshell5 kscreen
```
