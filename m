From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.0rc4 -> 0.9.0.post1
Date: Thu, 27 Oct 2016 14:24:38 +0000
Message-ID: <19759.c256656302@nixpkgs.nixlore.dev>
In-Reply-To: <19759@nixpkgs.nixlore.dev>
References: <19759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19759#issuecomment-256656302
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked deeply yet, but two things jump to mind:
1. You need to include your module in the big list o' modules that NixOS includes (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/module-list.nix)
2. I'd probably call the module `buildbot-master` or something similar, since it seems likely that people will eventually want a `buildbot-worker` module to handle worker configuration.
