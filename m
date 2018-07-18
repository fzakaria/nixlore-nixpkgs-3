From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically download virtualbox oracle extpack if allowUnfree = true
Date: Wed, 18 Jul 2018 22:57:25 +0000
Message-ID: <34796.c406099603@nixpkgs.nixlore.dev>
In-Reply-To: <34796@nixpkgs.nixlore.dev>
References: <34796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34796#issuecomment-406099603
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can create a separate `virtualbox-with-extension-package` that contains everything from `virtualbox`, plus the extension pack. All files except the extension pack can be either copied or symlinked form the original `virtualbox` package (which is built by hydra) so the build would be trivial and fast.
