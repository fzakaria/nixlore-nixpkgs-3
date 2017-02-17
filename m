From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon: add support for 'idle' IO scheduling class
Date: Fri, 17 Feb 2017 13:32:13 +0000
Message-ID: <22672.c280650025@nixpkgs.nixlore.dev>
In-Reply-To: <22672@nixpkgs.nixlore.dev>
References: <22672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22672#issuecomment-280650025
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 I had assumed that the motivation for this was as you described; for many services there's definitely levels of commitment and it makes some sense to reflect that in the interface, but it's not clear how best to do it ...  An alternative approach is to document a general procedure for service resource control via systemd.

Fwiw, I've had more luck using cgroups to constrain Nix builds (giving fewer io slices, constraining memory, &c).
