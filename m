From: "sh01" <sh01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: Set --confloaddir=/etc/mpv
Date: Sat, 23 Apr 2016 05:17:38 +0000
Message-ID: <14859.c213666667@nixpkgs.nixlore.dev>
In-Reply-To: <14859@nixpkgs.nixlore.dev>
References: <14859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14859#issuecomment-213666667
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra The package was recently updated to mpv 0.17, and I just noticed that this version doesn't actually build the encoding feature (or, indeed, encoding-profiles.conf) by default anymore. The changelog entry on https://github.com/mpv-player/mpv/releases makes me wonder what the future of the feature is.

I was working on a way to support a mix of config files (by dropping the confload change, symlinking the /etc/mpv files into the nix-store-mpv-etc dir, and doing so optionally for encoding-profiles depending on a package option), but given the above I suspect this is not worth it anymore.

Let me know what you think; I'd still be happy to go ahead with that version if you think this makes more sense, but it does complicate the package file a little for at this point dubious benefit.
