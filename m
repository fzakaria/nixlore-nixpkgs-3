From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebkit contains a forbidden reference to /tmp/nix-build-qtwebkit-5.6.2.drv-0
Date: Tue, 16 May 2017 09:03:26 +0000
Message-ID: <25585.c301720757@nixpkgs.nixlore.dev>
In-Reply-To: <25585@nixpkgs.nixlore.dev>
References: <25585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25585#issuecomment-301720757
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC I've seen more Qt packages that have this problem.  I assume the short-term solution would be to have a hook that you can explicitly add to remove all such RPATH references. (or extend the current one with an explicit option)

I think it should break nothing, as the TMPDIR paths should be nonexistent normally.
