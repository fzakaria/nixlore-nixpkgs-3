From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby build segfaults when nix-daemon runs inside a `ulimit -s 300000`
Date: Thu, 14 Jun 2018 22:12:19 +0000
Message-ID: <41997.c397454260@nixpkgs.nixlore.dev>
In-Reply-To: <41997@nixpkgs.nixlore.dev>
References: <41997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41997#issuecomment-397454260
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another workaround would be using gcc6, perhaps: https://github.com/rbenv/ruby-build/issues/1092
https://github.com/rbenv/ruby-build/issues/1115 .

I wonder if this happens in latest version?

That's quite the stack size limit (300MB!), so it seems surprising ruby exhausts it during the build?

However setting consistent limits seems like a good idea-- IIRC there's a TODO for this already near where we set the limit for core dumps :).
