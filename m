From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Thu, 11 Mar 2021 08:19:39 +0000
Message-ID: <77383.c796556804@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#issuecomment-796556804
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the chroot closure can be prepared before, so the `nix-store --query` call is not needed in service.

I was tracking down the SIGABRT issue and the last relevant strace message is the `loolforkit` service loading
`/nix/store/gnrc4wjydnvz74mh6z683yd63k59sh7g-dejavu-fonts-2.37/share/fonts/truetype/DejaVuMathTeXGyre.ttf`. Pretty weird.
