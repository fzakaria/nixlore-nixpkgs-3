From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh VerifyHostKeyDNS=yes can not verify sshfp-rr via dnssec
Date: Thu, 15 Dec 2016 17:11:11 +0000
Message-ID: <12470.c267384344@nixpkgs.nixlore.dev>
In-Reply-To: <12470@nixpkgs.nixlore.dev>
References: <12470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12470#issuecomment-267384344
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DNSSEC is mainly interesting on resolver side. Resolvers should validate data (according to DNSSEC) even if the client doesn't express any interest in that.

There are other advantages in client setting `edns0` in the query, though probably nothing that would feel significant to most users. For example, it permits to get much longer reply in a single UDP. Without it only 512B is allowed.

I'll test that locally for some time to check for larger problems.
