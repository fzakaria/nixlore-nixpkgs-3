From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler_HEAD: hash problems due to #8567
Date: Sun, 04 Oct 2015 23:17:46 +0000
Message-ID: <9005.c145400597@nixpkgs.nixlore.dev>
In-Reply-To: <9005@nixpkgs.nixlore.dev>
References: <9005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9005#issuecomment-145400597
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bundix is still broken, refuses to install : 

```
output path ‘/nix/store/v7kmrgydx4zdfnvbfby3rh7aj1gnps7f-bundler-a2343c9’ should have r:sha256 hash ‘1p7kzhmicfljy9n7nq3qh6lvrsckiq76ddypf6s55gfh1l98z4k9’, instead has ‘06qsai4ac3i2xlr7nbc4anh4cy6jd9jjf3rpj254g9gwshqv0qgr’
cannot build derivation ‘/nix/store/a8zivn51bd937bd877ff0p56wxfy5xm3-ruby-2.1.3-p0-bundler-2015-01-11.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zmh4si928mngaaq4ywxsmn6zd465p5d7-bundix.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/zmh4si928mngaaq4ywxsmn6zd465p5d7-bundix.drv’ failed
```

However, bundler_HEAD installs properly. The only difference I could spot was bundler_HEAD is installed with ruby-2.2.2 by default, whereas bundix installs bundler_HEAD with ruby-2.1.3
