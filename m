From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UX: Should we use a NixOS short version?
Date: Mon, 02 Dec 2019 13:04:30 +0000
Message-ID: <74276.c560387793@nixpkgs.nixlore.dev>
In-Reply-To: <74276@nixpkgs.nixlore.dev>
References: <74276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74276#issuecomment-560387793
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that would be enough.

`PRETTY_NAME` is the right place:

>A pretty operating system name in a format suitable for presentation to the user. May or may not contain a release code name or OS version of some kind, as suitable. If not set, defaults to "PRETTY_NAME="Linux"". Example: "PRETTY_NAME="Fedora 17 (Beefy Miracle)"".

Our lsb-release script uses that too: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/lsb-release/lsb_release.sh#L156

That should improve Pantheon about panel, Mumble and Steam (and thereby Protondb).
