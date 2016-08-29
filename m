From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [RFC/WIP] multiple-outputs: Change the order of outputs to have binaries in the primary output
Date: Mon, 29 Aug 2016 12:02:22 +0000
Message-ID: <14766.c243104893@nixpkgs.nixlore.dev>
In-Reply-To: <14766@nixpkgs.nixlore.dev>
References: <14766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14766#issuecomment-243104893
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping on this. I would really prefer to not have `${pkgs.perl}/bin/perl`-style references in users' custom scripts or systemd services silently broken when upgrading to 16.09 (or even in any future release where some additional packages might be converted to multiple outputs) and so far no other solutions to this have materialized.

This should be stable enough to not cause big breakage, e.g. Gnome3 and KDE5 on Linux build fine and Darwin seems ok too.
