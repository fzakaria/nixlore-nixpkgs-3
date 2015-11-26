From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PAM: reorganize the way pam_ecryptfs and pam_mount get their password
Date: Thu, 26 Nov 2015 11:37:38 +0000
Message-ID: <11195.c159891097@nixpkgs.nixlore.dev>
In-Reply-To: <11195@nixpkgs.nixlore.dev>
References: <11195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11195#issuecomment-159891097
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman / @ts468 / @nbp 

To be clear, we don't want to prevent `ecryptfs = true && unixAuth = false`. It's a perfectly reasonable setting for some some situations (for instance `ssh` public key authentication).

However, we do want to prevent `pam_deny` disappearing as a result since the (implicit?) assumption on NixOS is that `pam_deny` is always there to "catch-all" at the bottom of the pam stack.
