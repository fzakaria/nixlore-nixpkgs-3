From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.printing.*-linux (cups) is failing
Date: Sat, 16 Apr 2016 19:24:29 +0000
Message-ID: <14748.c210877172@nixpkgs.nixlore.dev>
In-Reply-To: <14748@nixpkgs.nixlore.dev>
References: <14748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14748#issuecomment-210877172
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I figured it out. The problem is that `cupsd -l` forks into the background, whereas the upstream service expects it to remain in the foreground, consequently, systemd will think that the service has completed and thus record it as inactive.
