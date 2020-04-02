From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: referencing /dev/disk/by-partuuid/... in postBootCommands hangs after systemd updated from 220 to 225
Date: Thu, 02 Apr 2020 19:05:12 +0000
Message-ID: <16460.c608047960@nixpkgs.nixlore.dev>
In-Reply-To: <16460@nixpkgs.nixlore.dev>
References: <16460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16460#issuecomment-608047960
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I'm 80% sure this is happening because `/dev/urandom` doesn't start working until entropy is provided later in the boot process. I observed the problem still happens if I directly reference /dev/sda4 (which maps to the correct partition about half the time; fortunately my other disk doesn't have a partition 4).

I'm not sure why switching to `/dev/sda4` worked for me earlier, but that was a long time ago.

I will try just moving this later in the boot process. I don't need swap so early.
