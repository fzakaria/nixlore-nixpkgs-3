From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvtm doesn't build for aarch64
Date: Wed, 01 Apr 2020 05:21:21 +0000
Message-ID: <83575.c607038652@nixpkgs.nixlore.dev>
In-Reply-To: <83575@nixpkgs.nixlore.dev>
References: <83575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83575#issuecomment-607038652
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some debugging/brainstorming in irc and comming across a possible cause, I added `'patchShebangs .'` in the `postPatch` section in dvtm.nix. The docs suggest this can't hurt, but it's also not fixing it. Still not sure why `tic` seemingly isn't available.
