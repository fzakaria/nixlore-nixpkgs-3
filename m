From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Automatic DNSSEC signatures & key schedule for nsd
Date: Fri, 17 Nov 2017 09:57:22 +0000
Message-ID: <31724.c345198011@nixpkgs.nixlore.dev>
In-Reply-To: <31724@nixpkgs.nixlore.dev>
References: <31724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31724#issuecomment-345198011
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking only at the BIND changes (for now).

> checking python2 version >= 2.7 or python3 version >= 3.2... found

Python 3 instead of 2, please!

Another possibility would be to always build with the tools but separate them into another output.  (Python* by itself would make a large fraction of runtime closure and I can understand not everyone needs the tools.)  I certainly don't have a strong opinion on this choice; I might lean slightly to have seccomp by default, too.  /cc maintainers: @viric, @peti.
