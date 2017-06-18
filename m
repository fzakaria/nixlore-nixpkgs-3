From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zram-reloader.service broken by security.lockKernelModules
Date: Sun, 18 Jun 2017 08:36:01 +0000
Message-ID: <26686.c309264378@nixpkgs.nixlore.dev>
In-Reply-To: <26686@nixpkgs.nixlore.dev>
References: <26686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26686#issuecomment-309264378
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was more thinking that `zram-reloader.service` could just be
disabled if `security.lockKernelModules` is enabled, which would at
least prevent `nixos-rebuild` from always complaining about it, but
having it run once before modules are locked does sound better.
