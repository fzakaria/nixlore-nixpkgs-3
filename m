From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Rework grsecurity support
Date: Fri, 10 Jun 2016 12:41:46 +0000
Message-ID: <16107.c225171594@nixpkgs.nixlore.dev>
In-Reply-To: <16107@nixpkgs.nixlore.dev>
References: <16107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16107#issuecomment-225171594
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin ah, yes, Xen and friends may not work so well with the default NixOS kernel (UDEREF and some memory sanitization features are said to cause problems for Virtualbox/Xen, but I've never had cause to use anything but KVM). My goal is that building custom variants should be utterly trivial, so I'm sure we can figure something out, but I don't think there's anything in the new implementation that prevents iterating on that part of the interface (it's the part I'm least happy about btw).
