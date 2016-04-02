From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Remove pkgs aliases
Date: Sat, 02 Apr 2016 17:28:34 +0000
Message-ID: <14398.c204763032@nixpkgs.nixlore.dev>
In-Reply-To: <14398@nixpkgs.nixlore.dev>
References: <14398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14398#issuecomment-204763032
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aneeshusa any package defined in `packageOverrides` is using the newly defined packages (`pkgs` corresponds to `super`) Thus, setting your own packages there should be fine, as long as you are not making aliases in your own configuration file.

However, if Nixpkgs defines `openssl = self.openssl_1_0_2;` and you set the attribute `openssl_1_0_2` in `packageOverrides`, then it will no longer be taken into account by packages which are using `openssl`, you will have to add the alias in `packageOverrides` too.

The static analysis already use `packageOverrides` as inputs, so yes this will work.  On the other hand, if you run it today, you will see ~21k issues, which are Nixpkgs issues.

No, you should not switch to `overridePackages`, which is much more costly.  At the moment, Nixpkgs's `self` is a _weaker_ binding equivalent to `rec`.
