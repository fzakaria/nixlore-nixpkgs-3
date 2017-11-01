From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clementineFree segfaults
Date: Wed, 01 Nov 2017 23:13:12 +0000
Message-ID: <30894.c341270887@nixpkgs.nixlore.dev>
In-Reply-To: <30894@nixpkgs.nixlore.dev>
References: <30894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30894#issuecomment-341270887
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt `clementineFree` could play anything as it has no wrapper registering GStreamer plugins. The GStreamer wrapping in `clementine/default.nix` could pretty easily be moved as a helper function and be used directly in `all-packages.nix` to wrap both the free and the spotify enhanced versions.
