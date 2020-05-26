From: "blogle" <blogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds support for infiniband network interfaces
Date: Tue, 26 May 2020 19:57:08 +0000
Message-ID: <74283.c634246570@nixpkgs.nixlore.dev>
In-Reply-To: <74283@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283#issuecomment-634246570
X-GitHub-Login: blogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I was driving this project in an effort to mount our lustre filesystems across our data center hosts. Ultimately I ran into major headaches trying to get that software to run as expected under NixOS (mofed ko's + lustre client rpms). The source code for both have significant number of absolute paths, and the lustre client ultimately uses init scripts that systemd based distros are expected to call into. In the end I had a mounted filesystem, where any fs operations hung the system - though the lustre equivalents worked as expected.

Sadly I dont have any urgency to clean this up, or move it forward. We are going to stick to ubuntu as the base distro on these systems, and if we end up having excess capacity down the road I might look to try again.
