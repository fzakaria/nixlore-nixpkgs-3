From: "dgchurchill" <dgchurchill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Also allow imagemagick dependency when using withNS
Date: Tue, 16 Jul 2019 22:01:22 +0000
Message-ID: <64901.c512004852@nixpkgs.nixlore.dev>
In-Reply-To: <64901@nixpkgs.nixlore.dev>
References: <64901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64901#issuecomment-512004852
X-GitHub-Login: dgchurchill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven’t tested on Linux but `(image-type-available-p ‘imagemagick)` does return `t` on macOS with this change. In case you’re not aware note that you also have to add an override or overlay that passes the imagemagick derivation in. The definition of `emacs` in `all-packages.nix` has `imagemagick = null`.
