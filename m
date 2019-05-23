From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libglvnd broken on darwin
Date: Thu, 23 May 2019 07:12:21 +0000
Message-ID: <61921.c495096305@nixpkgs.nixlore.dev>
In-Reply-To: <61921@nixpkgs.nixlore.dev>
References: <61921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61921#issuecomment-495096305
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I wasn't aware darwin was using libglvnd at all!

Making `addOpenGLRunpath` a no-op on darwin as suggested in https://github.com/NixOS/nixpkgs/pull/60985#discussion_r286762496 won't work, as we explicitly call `addOpenGLRunpath` on certain binaries and `.so` files, which likely don't even exist on darwin, so the calls to `addOpenGLRunpath` itself would need to be made conditional.

Is darwin using more mesa drivers than the swrast? Do we have the same problems as in https://github.com/NixOS/nixpkgs/pull/60985 there, too? If we do, is there something analogous we can do on darwin (call `install_name_tool` in `addOpenGLRunpath` if it's a dylib)?

Unfortunately, due to lack of hardware, I can't test this myself. I could make a PR calling `addOpenGLRunpath` only on darwin, though.
