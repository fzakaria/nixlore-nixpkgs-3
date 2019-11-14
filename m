From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarts of accountservice crashes gnome3
Date: Thu, 14 Nov 2019 20:02:15 +0000
Message-ID: <47475.c554055446@nixpkgs.nixlore.dev>
In-Reply-To: <47475@nixpkgs.nixlore.dev>
References: <47475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47475#issuecomment-554055446
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing the `systemd.services.accounts-daemon.restartIfChanged = false;` workaround on one laptop and not on another.

On the laptop without the workaround, upgrading from `19.09.1160.a22b018900` to `19.09.1172.2d896998dc9` caused `gnome-shell` to crash.

On the laptop with the workaround, upgrading to that version from an older version (`19.09.1149.107e2b7b29f`) did not lead to a `gnome-shell` crash.

@worldofpeace, why did you say this is not a sufficient workaround? It's kind of a pain to test so I can easily believe I'm missing something.

Is it important to restart `accounts-daemon` on upgrade? I assume no other distro has reported this bug or there'd hopefully be more activity in the upstream bug report. Are other distros just not restarting it on upgrade for some reason, maybe?

Perhaps it's that… because NixOS treats `accounts-daemon` as changed if any of its transitive dependencies change, we upgrade+restart it a lot more frequently than anybody else does? Maybe nobody else is noticing because `accounts-daemon` changes rarely and other distros aren't triggering the crash often enough to annoy people into investigating?
