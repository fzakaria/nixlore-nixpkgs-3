From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.5-jupyter: Fix build issue #17902
Date: Mon, 29 Aug 2016 17:31:08 +0000
Message-ID: <18025.c243193915@nixpkgs.nixlore.dev>
In-Reply-To: <18025@nixpkgs.nixlore.dev>
References: <18025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18025#issuecomment-243193915
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did apply the patch for 3.4, 3.5, 3.6. The version 3.3 didn't seem to be affected: (`nix-shell -p python33 --pure --run "python3-config --ldflags"` yields `-ldl -lncurses -framework CoreFoundation -lpython3.3m -framework CoreFoundation`)
I did apply it to version 3.6 also, even though this one does currently not build for darwin, because of the `glibc` dependency, which should be made linux only.
I also made the changes in pyqt only apply to darwin. I think however that the way I did it, nix will probably still need to rebuild it on linux. I don't know if this could be done in a better way.
