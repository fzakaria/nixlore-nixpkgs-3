From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin llvm failure on staging-next
Date: Thu, 31 Jan 2019 12:20:15 +0000
Message-ID: <54370.c459324185@nixpkgs.nixlore.dev>
In-Reply-To: <54370@nixpkgs.nixlore.dev>
References: <54370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54370#issuecomment-459324185
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hooray this seems resolved upstream and happily it looks like it has even been "ported" to the 7 release branch!!

https://github.com/llvm-mirror/llvm/commit/57567def148f387153a8149fb590bd39b1b006a1

That commit replaces the patch used from Debian, and hopefully fixes things with Darwin as well. At least the bits caused by this adventure xD.

Barely tested it yet, but here's the change I'm using/trying now: https://github.com/dtzWill/nixpkgs/commit/63ec18c379ebb00161a9870a6eb3ad83fdc3deb6
