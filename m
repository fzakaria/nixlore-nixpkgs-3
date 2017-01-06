From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skype: paxmark to fix execution on PaX-enabled kernels
Date: Fri, 06 Jan 2017 06:24:56 +0000
Message-ID: <21694.c270840763@nixpkgs.nixlore.dev>
In-Reply-To: <21694@nixpkgs.nixlore.dev>
References: <21694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21694#issuecomment-270840763
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this a known problem?

Yes; `patchelf` and `paxctl` don't always play nice when dealing with pre-compiled binaries. Sometimes changing the order works, but there are cases where it doesn't work at all (tor-browser being one).
