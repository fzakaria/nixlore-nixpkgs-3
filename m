From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth allowing users to define own ssh pubkey
Date: Fri, 08 Sep 2023 21:28:20 +0000
Message-ID: <31611.c1712243312@nixpkgs.nixlore.dev>
In-Reply-To: <31611@nixpkgs.nixlore.dev>
References: <31611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31611#issuecomment-1712243312
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**I can still reproduce this vulnerability on 23.05.**

The [current implementation](https://github.com/NixOS/nixpkgs/blob/9d56365451588555cb21a50f28dbeac6c2d628d0/nixos/modules/security/pam.nix#L530) uses `config.services.openssh.authorizedKeysFiles` which [defaults to](https://github.com/NixOS/nixpkgs/blob/9d56365451588555cb21a50f28dbeac6c2d628d0/nixos/modules/services/networking/ssh/sshd.nix#L544-L545) `%h/.ssh/authorized_keys:/etc/ssh/authorized_keys.d/%u`.
