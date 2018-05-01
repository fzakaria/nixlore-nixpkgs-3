From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (nixos-install & nixos-enter) Chroot cannot resolve dns names
Date: Tue, 01 May 2018 06:31:32 +0000
Message-ID: <39665.c385609184@nixpkgs.nixlore.dev>
In-Reply-To: <39665@nixpkgs.nixlore.dev>
References: <39665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39665#issuecomment-385609184
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing this is because nixos-enter doesn't create a resolv.conf. I think the appropriate solution would be to bind-mount that in from the host system.

As a workaround, you should be able to make it work by running `cp /etc/resolv.conf /mnt/etc/`.
