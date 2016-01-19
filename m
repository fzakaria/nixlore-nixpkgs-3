From: "enko" <enko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh VerifyHostKeyDNS=yes can not verify sshfp-rr via dnssec
Date: Tue, 19 Jan 2016 16:35:20 +0000
Message-ID: <12470.c172909125@nixpkgs.nixlore.dev>
In-Reply-To: <12470@nixpkgs.nixlore.dev>
References: <12470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12470#issuecomment-172909125
X-GitHub-Login: enko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug a bit into it and seems debian is patching its ssh with this patch:

http://anonscm.debian.org/cgit/pkg-ssh/openssh.git/plain/debian/patches/dnssec-sshfp.patch

Which seem to fix this issue.
