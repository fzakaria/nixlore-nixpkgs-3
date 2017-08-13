From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 14:59:24 +0000
Message-ID: <28228.c322047122@nixpkgs.nixlore.dev>
In-Reply-To: <28228@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#issuecomment-322047122
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not like `~/.config/nixpkgs/overlay.nix` because it implies that a file should be modified, and I am less convinced that we would have tools to handle the content of a file compared to having tools handle the content of a directory.

For example, the rust-overlay can be install with the following script:
https://github.com/mozilla/nixpkgs-mozilla/blob/master/rust-overlay-install.sh

In the Nixpkgs argument, there is a different way of calling Nixpkgs which makes it clear that this is not the ordinary Nixpkgs.

With the NIX_PATH, or -I, there is a deliberate configuration setup by the user.

With the file and the directory, external tools can been adding both of these, without the user noticing the fact that it might be using both.  I think we should probably support both at the same time, where for example the content of the directory is appended to the list provided by `overlay.nix` or the opposite.
