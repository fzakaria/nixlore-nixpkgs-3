From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add options for kexAlgorithms, ciphers and MACs
Date: Fri, 13 Jul 2018 02:14:25 +0000
Message-ID: <39232.c404704698@nixpkgs.nixlore.dev>
In-Reply-To: <39232@nixpkgs.nixlore.dev>
References: <39232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39232#issuecomment-404704698
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If openssh only adds new ones to the defaults when they have been well reviewed

I have no idea how they do this, but we essentially have 3 options:

1. Leave it to upstream (no maintenance, but insecure)
2. Maintain our own white-list which *will* get out of date
3. Maintain our own black-list which *may* mean the introduction of possibly insecure ciphers

I think option 3 is "Least-Bad (tm)".
