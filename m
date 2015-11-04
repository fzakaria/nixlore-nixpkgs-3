From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium is not adequately sandboxed on Linux 3.4
Date: Wed, 04 Nov 2015 15:51:58 +0000
Message-ID: <895.c153771003@nixpkgs.nixlore.dev>
In-Reply-To: <895@nixpkgs.nixlore.dev>
References: <895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/895#issuecomment-153771003
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changed in terms of supporting the setuid sandbox on non-NixOS?

Yes, without `CONFIG_USER_NS` in particular. Perhaps those users would be happy enough to run without sandboxing?

> Nix packages aren't supposed to be tightly coupled to NixOS, are they?

There certainly are aspects that cause problems on non-NixOS. Even for our glibc the support for 2.6.32 kernel wasn't self-evident (b5a605c269) but that was possible to fix easily. This issue might not be.
