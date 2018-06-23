From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable fortify and stackprotector hardening for spl/zfs.
Date: Sat, 23 Jun 2018 12:47:13 +0000
Message-ID: <42430.c399675488@nixpkgs.nixlore.dev>
In-Reply-To: <42430@nixpkgs.nixlore.dev>
References: <42430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42430#issuecomment-399675488
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Please have a look.

I think that we should not allow different gcc hardening settings for out-of-tree module compilations and for the kernel. I would have this setting passed through from the kernel derivation so that we can ensure that the ABI matches with the module. This is something for a followup PR, probably going through all the packages in "linuxPackagesFor".
