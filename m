From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zram-reloader.service broken by security.lockKernelModules
Date: Sun, 18 Jun 2017 08:27:44 +0000
Message-ID: <26686.c309264046@nixpkgs.nixlore.dev>
In-Reply-To: <26686@nixpkgs.nixlore.dev>
References: <26686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26686#issuecomment-309264046
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best you can do is order the unit before locking occurs, so that it at least has an opportunity to work once (at boot), but it will fail on all subsequent reloads. That's just how the feature works, I'm afraid.
