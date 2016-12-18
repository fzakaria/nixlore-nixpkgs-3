From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Unstable and 16.09 Release Channel Not Updating
Date: Sun, 18 Dec 2016 17:17:42 +0000
Message-ID: <21145.c267833609@nixpkgs.nixlore.dev>
In-Reply-To: <21145@nixpkgs.nixlore.dev>
References: <21145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21145#issuecomment-267833609
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I messaged to #nixos:

> as I understand it, the issue is pytest has a test where it chmods a directory to 0000
> and expects to not be able to write in there. If it can write, the test fails. with user
> namespacing, it can write . hydra is running unstable nix, which turns on user
> namespacing. the reason this test started failing out of the blue is because the nix
> daemon is, technically, an impure input. so it didn't start failing as soon as nix was
> changed, but the next time a big rebuild came around. to make things worse,
> nixUnstable had a schema change, so hydra can't just be reset to nix-stable.
