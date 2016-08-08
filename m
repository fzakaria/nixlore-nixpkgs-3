From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: set default for boot.tmpOnTmpfs to true
Date: Mon, 08 Aug 2016 14:23:09 +0000
Message-ID: <17494.c238253294@nixpkgs.nixlore.dev>
In-Reply-To: <17494@nixpkgs.nixlore.dev>
References: <17494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17494#issuecomment-238253294
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cmfwyp Subjectively that would be a bigger problem on NixOS because it's the main platform for overall Nix development and also for Hydra hosts, which together (anecdotally!) account for almost all "big" builds in the Linux/Nix world.

That said, I also do like `/tmp` more for storing builds precisely because of its FHS semantics (they are not needed to be "persistent"). Also, speed and disk wear concerns for small builds are important too.

I'm not sure how this problem should be solved. For some prior experience, on Arch Linux `/tmp` is used for builds by `yaourt` which is a popular tool for building and installing packages from source. I needed to remount `/tmp` or move build to somewhere enough times for me to remember (but not really frequently) when I had 2 and later 4GB of RAM.
