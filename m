From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zram-reloader.service broken by security.lockKernelModules
Date: Sun, 18 Jun 2017 08:24:21 +0000
Message-ID: <26686.c309263917@nixpkgs.nixlore.dev>
In-Reply-To: <26686@nixpkgs.nixlore.dev>
References: <26686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26686#issuecomment-309263917
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `zram` module is loaded; the "problem" is that the
`zram-reloader.service` unit tries to unload and reload the module
(to, I'd guess, ensure that the module's parameters match what's been
specified in the NixOS configuration).
