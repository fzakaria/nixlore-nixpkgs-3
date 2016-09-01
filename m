From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: "unable to decommit memory: Invalid argument"
Date: Thu, 01 Sep 2016 12:19:43 +0000
Message-ID: <18118.c244061526@nixpkgs.nixlore.dev>
In-Reply-To: <18118@nixpkgs.nixlore.dev>
References: <18118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18118#issuecomment-244061526
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone understand the implications of this setting, i.e. does it reduce performance in any significant way etc.?

The idea is to reduce the number of system calls. With `--enable-large-address-space`, GHC `mmap`s a 1TB region of virtual memory and does its own allocations there. Disabling this feature will incur a small performance penalty when allocating.

GHC has a different implementation of `--enable-large-address-space` if it doesn't detect MADV_FREE, so I think forcibly disabling that check in the configure script is the right way to go. That way there is no performance penalty (even if it is small).
