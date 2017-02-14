From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf fails in chromium 56 build with widevine plugin
Date: Tue, 14 Feb 2017 12:30:05 +0000
Message-ID: <22333.c279695093@nixpkgs.nixlore.dev>
In-Reply-To: <22333@nixpkgs.nixlore.dev>
References: <22333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22333#issuecomment-279695093
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error in patchelf can be reproduced without running the chromium build:
- get a google-chrome package from https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb (unfortunately I don't know where else to get libwidevinecdm.so)
- unpack the .deb
- unpack data.xz
- `patchelf --set-rpath "" data/opt/google/chrome/libwidevinecdm.so`
