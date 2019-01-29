From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Tue, 29 Jan 2019 14:22:34 +0000
Message-ID: <54707.c458557471@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-458557471
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, to avoid having to rebuild the world when you want to use something from staging, it is often possible to checkout certain evaluation that was already build by hydra (one that has low number queued/grey jobs):

https://hydra.nixos.org/jobset/nixpkgs/staging

For example I can try the first one with only 257 queued jobs and not many failures

![image](https://user-images.githubusercontent.com/705123/51914417-15ac4e80-23d9-11e9-892e-f18c65e08682.png)

I make sure the pantheon changes are there:

https://github.com/NixOS/nixpkgs/blob/bd62ac6b88c6690294a6c257f9fe5dd8bcbb2b00/nixos/modules/services/x11/desktop-managers/pantheon.nix

and then I try to build from that commit. Thankfully, none of the failures are affecting us so Nix will just fetch the build derivations.
