From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers = false; can lock you out of root
Date: Tue, 11 Aug 2020 20:16:35 +0000
Message-ID: <7308.c672256937@nixpkgs.nixlore.dev>
In-Reply-To: <7308@nixpkgs.nixlore.dev>
References: <7308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7308#issuecomment-672256937
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-posting from #95130 now that I've noticed this ticket:

> https://github.com/NixOS/nixpkgs/blob/3a78bb222c585baf3a48740e1887e4fd71e7a35e/nixos/modules/config/users-groups.nix#L580-L584
>
> Why are members of the `wheel` group necessarily considered privileged enough to change user account passwords (in this case, presumably by changing the NixOS configuration) or otherwise save users from being locked out of their accounts?  Is this assuming `security.sudo.enable = true` (which the code does not check), or am I just missing something?

(I wondered now whether maybe the `security.sudo.enable` option just didn't exist in the days when ticket numbers had only four digits, but that doesn't seem to have been the case.)
