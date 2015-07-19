From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Staging merge
Date: Sun, 19 Jul 2015 06:23:54 +0000
Message-ID: <8844.c122633194@nixpkgs.nixlore.dev>
In-Reply-To: <8844@nixpkgs.nixlore.dev>
References: <8844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8844#issuecomment-122633194
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed! Hydra shows a few thousand less failures and it's just finishing the last several builds; I'm running atop staging fine for almost a day. However, there are some nontrivial regressions shown:
- I can't reproduce the gnome3 problems &ndash; maybe they're some parallel-make problem, but the "identifier undeclared" message doesn't seem typical for those http://hydra.nixos.org/build/23764728
- I can reproduce libreOffice not building, but I suspect it's some simple not-really-a-problem that used to be hidden by #7524 /cc maintainers @viric, @7c6f434c.
- I can reproduce qt5 (base) not building. It errors on some missing postgre symbols during linking. It's a bit suspicious to me that it also reports missing _both_ alsa and pulseaudio, though that doesn't make it stop and maybe that's normal in the _base_ module. /cc @ttuegel.
