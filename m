From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Salt minion improvements
Date: Mon, 16 Jul 2018 20:30:00 +0000
Message-ID: <41977.c405371699@nixpkgs.nixlore.dev>
In-Reply-To: <41977@nixpkgs.nixlore.dev>
References: <41977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41977#issuecomment-405371699
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm questioning this way of adding to PATH now. A user could also just set `systemd.services.salt-minion.path = config.environment.profiles` in their own module to get access to all installed program. It seems to be a source of potential non-reproducibility. Adding something to `environment.systemPackages` (which happens a lot in my system) could potentially alter binaries and stuff, which can have an effect on salt-minion, which seems weird. What's your motivation for doing it this way?

Maybe it would be better to just mention in the option description how users can add some packages to PATH for salt-minion (via `systemd.services.salt-minion.path`).
