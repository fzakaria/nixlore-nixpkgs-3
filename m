From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] react-native-debugger: init at 0.7.18
Date: Tue, 03 Apr 2018 11:12:17 +0000
Message-ID: <38327.c378213807@nixpkgs.nixlore.dev>
In-Reply-To: <38327@nixpkgs.nixlore.dev>
References: <38327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38327#issuecomment-378213807
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, just did some research: first of all it seems as especially the shared objects `libnode.so` and `libffmpeg.so` are used by from the upstream source (the electron apps `postman`, `postman` and `kodestudio` use the `libnode.so` bundled with the original package). Furthermore our `nodejs` package doesn't have a `libnode.so` in its output, just dev headers, binaries and docs.

The same can be observed with `libffmpeg`: `kodestudio`, `postman` and `vivaldi` use the upstream `libffmpeg`, furthermore `nix-build -A ffmpeg.all` doesn't have a prebuilt shared object so I guess that the current approach should be fine.

However I'm clearly aware that in the end a build from source might be the better solution, however this requires some more significant changes in nixpkgs I won't have time to develop/maintain ATM, but in case we build electron apps from source some day (see the issues I linked above), I'd offer to rewrite this derivation accordingly %)
