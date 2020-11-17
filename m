From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Clocks registered multiple times as Shell search provider
Date: Tue, 17 Nov 2020 02:18:59 +0000
Message-ID: <14718.c728642707@nixpkgs.nixlore.dev>
In-Reply-To: <14718@nixpkgs.nixlore.dev>
References: <14718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14718#issuecomment-728642707
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still shown twice for me. I suspect it is because Control Center inherits `${gnome-clocks}/share` to `XDG_DATA_DIRS` from `gnome-shell` in addition to picking it up from `/run/current-system/sw/share`.
