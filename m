From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.36.1 -> 0.38.0
Date: Mon, 11 Apr 2016 10:48:54 +0000
Message-ID: <14587.c208280765@nixpkgs.nixlore.dev>
In-Reply-To: <14587@nixpkgs.nixlore.dev>
References: <14587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14587#issuecomment-208280765
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, depending on `nvidia-cg` is not nice indeed. Let's add `withOgre` option -- you can find inspiration for example [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/rosegarden/default.nix) (but IMHO it's better to add `lib` to package arguments and use `lib.optional` instead of `stdenv.lib.optional` -- seems cleaner).
