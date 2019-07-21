From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow GRUB password protection
Date: Sun, 21 Jul 2019 16:52:26 +0000
Message-ID: <20272.c513570007@nixpkgs.nixlore.dev>
In-Reply-To: <20272@nixpkgs.nixlore.dev>
References: <20272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20272#issuecomment-513570007
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a crack at this #65231
This patch allows you to specify GRUB2 user accounts from a Nix config. Currently it just sets all user accounts as superusers, which I suspect is the most common use case. It should be straightforward to add more fine-grained permissions later if someone has the desire to do so.
This patch also only applies to GRUB2, since GRUB1 has an entirely different password system.
