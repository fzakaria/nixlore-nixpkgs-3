From: "rossabaker" <rossabaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building emacs-packages-deps fails: subdirs.el is missing
Date: Fri, 13 Dec 2019 21:27:40 +0000
Message-ID: <66706.c565614655@nixpkgs.nixlore.dev>
In-Reply-To: <66706@nixpkgs.nixlore.dev>
References: <66706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66706#issuecomment-565614655
X-GitHub-Login: rossabaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into similar trying to create a derivation for doom-emacs and using that as `programs.emacs.package`.  Like your `emacsP`, mine is built with `emacsWithPackages`, and then home-manager calls `emacsWithPackages` a second time.  `emacsWithPackages` doesn't include `share/emacs` in its output.  I hacked around it by adding `emacs` to the list [here](https://github.com/NixOS/nixpkgs/blob/ce013bb4304c6d94b2392997f77248c32bffce49/pkgs/build-support/emacs/wrapper.nix#L177).  I'm not sure that was right, but it's working for me.
