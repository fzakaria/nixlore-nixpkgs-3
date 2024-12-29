From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Sun, 29 Dec 2024 15:15:21 +0000
Message-ID: <69414.c2564755036@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-2564755036
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, personally, I won't push the nixos container thing forward. I came to the conclusion that I prefer the approach where you basically `nixos-install` into a container at `/var/lib/machines/foo` and write an nspawn unit for that (bootstrapping is a little tedious and something that I'd like to improve eventually).

If people are specifically interested in RFC108-like containers, there are two things in progress:
* https://github.com/fpletz/nixos-nspawn (for declarative containers)
* https://github.com/m1cr0man/python-nixos-nspawn (for imperative containers)

After a few discussions with others I realized that there are a few fixes in #140669 (and my fork that I use for containers as described above) that should be upstreamed into nixpkgs to make sure all implementers of such containers can profit from that. One example is #345899. I need to check if there are more things and after a chat with @ck3d I also plan to consolidate which things from `nixos/tests/systemd-machinectl.nix` may be good to have in our modules.

The future of RFC108-like implementations is something that @fpletz and @m1cr0man may have an answer for.

I'll remove my assignment here: this is explicitly for `nixos-container`.
