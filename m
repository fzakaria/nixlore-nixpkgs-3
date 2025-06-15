From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Android tools from source (adb, SDK, Android Studio, etc.)
Date: Sun, 15 Jun 2025 21:14:09 +0000
Message-ID: <75603.c2974695167@nixpkgs.nixlore.dev>
In-Reply-To: <75603@nixpkgs.nixlore.dev>
References: <75603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75603#issuecomment-2974695167
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AOSP is going to be in the tens of gigabytes for a full checkout. I'm not sure how much that shrinks if the git history is removed, but I also don't know if there is any tooling for that.

The `.git` directory is automatically removed. If the remaining files are still too large they could be split into multiple outputs, I think.

`chromium` has a similar problem, but I think they solved it by recompressing the upstream tarball with a higher compression level (search for `recompress` in `pkgs/applications/networking/browsers/chromium/common.nix`).
