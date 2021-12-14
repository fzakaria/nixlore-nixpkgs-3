From: "Kaligule" <Kaligule@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating new user during installation via configuration.nix can't log in after installation
Date: Tue, 14 Dec 2021 11:20:12 +0000
Message-ID: <55424.c993440536@nixpkgs.nixlore.dev>
In-Reply-To: <55424@nixpkgs.nixlore.dev>
References: <55424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55424#issuecomment-993440536
X-GitHub-Login: Kaligule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem. It might very well be what @lasers sugested: I created the user while still on the installation medium. From @AMDphreak's description it is clear that this is what he did as well.

I was able to solve it like this (after the finished installation)

1. try to login as kaligule and fail
2. login as root
3. edit the nixos config (`nano /etc/nixos/configuration.nix`) and **comment out** the part where the user (kaligule for me) is created
4. rebuild nixos (`nixos-rebuild switch`)
5. just to make sure (don't know if this is needed): log out and reboot: `reboot`
6. login as root again
7. edit the nixos config again, add back the part removed in 3.
8. like in point 5 (again, not sure if necessary): log out and reboot
9. log in as kaligule
