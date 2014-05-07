From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get glib, gtk+, harfbuzz and pango working on Darwin
Date: Wed, 07 May 2014 20:10:07 +0000
Message-ID: <2532.c42476881@nixpkgs.nixlore.dev>
In-Reply-To: <2532@nixpkgs.nixlore.dev>
References: <2532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2532#issuecomment-42476881
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to rely on the native iconv library, then we also need a native iconv executable. Does Darwin have that `iconv` in $PATH? If so, we should probably add it in `pkgs/build-support/native-darwin-cctools-wrapper/default.nix` and change the libiconv-\* attributes to assume that we have a native one on Darwin.
