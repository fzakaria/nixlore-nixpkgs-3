From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2: use python3 for #74295
Date: Wed, 27 Nov 2019 21:59:00 +0000
Message-ID: <74373.r323962392@nixpkgs.nixlore.dev>
In-Reply-To: <74373@nixpkgs.nixlore.dev>
References: <74373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74373#pullrequestreview-323962392
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

From looking at the [imports](https://github.com/eonpatapon/mpDris2/blob/d34b882106df216220ded8fcfd3cc9c20c114b1e/src/mpDris2.in.py#L54) you need `glib` and `libnotify` in `buildInputs`.
Please also port to using `python3Packages.buildPythonApplication`, where you'll need to set `format = "other";` to use the make build.

Then add `gobject-introspection` and `wrapGAppsHook` to `nativeBuildInputs`.
Note you can also drop `wrapPython` as `buildPythonApplication` automatically includes a variety of hooks.
