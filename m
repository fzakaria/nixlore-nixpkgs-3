From: "nilsmeyer" <nilsmeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Support network in initrd and entering LUKS passphrase via SSH
Date: Thu, 21 Jul 2016 21:23:00 +0000
Message-ID: <10460.c234388309@nixpkgs.nixlore.dev>
In-Reply-To: <10460@nixpkgs.nixlore.dev>
References: <10460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10460#issuecomment-234388309
X-GitHub-Login: nilsmeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For lack of a better idea where to put them:
`boot.initrd.network.ssh.hostRSAKey = "/etc/ssh/dropbear_host_rsa_key";`
`boot.initrd.network.ssh.hostECDSAKey = "/etc/ssh/dropbear_host_ecdsa_key";`

In the initrd they aren't there of course since /etc/ssh isn't available yet because the root fs isn't mounted. I'm currently trying to figure out how to copy files to the initrd with a deterministic path.
