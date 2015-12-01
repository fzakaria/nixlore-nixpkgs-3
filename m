From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra OOM NixOS test failures
Date: Tue, 01 Dec 2015 19:03:37 +0000
Message-ID: <10828.c161063800@nixpkgs.nixlore.dev>
In-Reply-To: <10828@nixpkgs.nixlore.dev>
References: <10828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10828#issuecomment-161063800
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Indeed, or maybe even file a bug in the kernel bugzilla. I'd say that code needs to either fall back to use vmalloc or specifically handle multiple pages, but let's see what the kernel devs say...

Anyway, even if the kernel devs fixed that code today, it would take a while until we update to a kernel with that fix. In the meantime, I think reducing `msize` would be a much more robust workaround that simply increasing the VM RAM size...
