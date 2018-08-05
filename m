From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam cannot connect to friends network
Date: Sun, 05 Aug 2018 06:11:07 +0000
Message-ID: <44254.c410498441@nixpkgs.nixlore.dev>
In-Reply-To: <44254@nixpkgs.nixlore.dev>
References: <44254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44254#issuecomment-410498441
X-GitHub-Login: jakefwoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an Australian who uses steam on NixOS I can confirm I'm experiencing the same issue on nixpkgs `18.03`. And that using `TZ=UTC steam` fixes the issue.

I've modified steam in my local nixpkgs to apply the workaround by adding `TZ=UTC` to the profile used by the chroot: https://github.com/Vodurden/nixpkgs/commit/2a7f0a49659af2cecb36ca5d5f798ffb4a24f914

I also noticed that this workaround only solves the issue if I launch steam through `steam &` on the command line or with `Command Line: run steam` in the plasma application launcher. If I launch steam through the Applications shortcut it doesn't seem to work. Not sure if that helps with diagnosing the root cause but I figure every detail helps \:)
