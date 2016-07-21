From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Support network in initrd and entering LUKS passphrase via SSH
Date: Thu, 21 Jul 2016 21:27:20 +0000
Message-ID: <10460.c234389430@nixpkgs.nixlore.dev>
In-Reply-To: <10460@nixpkgs.nixlore.dev>
References: <10460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10460#issuecomment-234389430
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that's because you need to specify such files directly so that they would be copied to Nix store:

`boot.initrd.network.ssh.hostRSAKey = /etc/ssh/dropbear_host_rsa_key;`

Yes, I understand this makes server' private keys world-readable. This feature should be used with understanding and care (for example, always use different SSH keys for this than your main ones!) before NixOS/nix#8 is implemented...
