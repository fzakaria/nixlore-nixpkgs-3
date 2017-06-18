From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zram-reloader.service broken by security.lockKernelModules
Date: Sun, 18 Jun 2017 08:39:14 +0000
Message-ID: <26686.c309264491@nixpkgs.nixlore.dev>
In-Reply-To: <26686@nixpkgs.nixlore.dev>
References: <26686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26686#issuecomment-309264491
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another idea is to make the reload service bail early if the lock is engaged or, equivalently, condition its execution on whether the locking unit is active. This combined with proper ordering should make using the reloader smoother. Ideally, it'd work once and then not bother trying after that.
