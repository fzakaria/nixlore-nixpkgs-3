From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-info broken on nixos-rebuild
Date: Mon, 05 Mar 2018 11:50:53 +0000
Message-ID: <36268.c370395822@nixpkgs.nixlore.dev>
In-Reply-To: <36268@nixpkgs.nixlore.dev>
References: <36268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36268#issuecomment-370395822
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to reiterate my suggestion above:

1. Revert the change to closureInfo *except* for the ISO generation (and VM tests?). On those builds, fail early at build-time with a message to upgrade.
2. After the branch-off, develop and test a variant of nixos-rebuild that figures out if a new daemon is needed and bypasses the daemon if so, or errors out if building without root (e.g. nixos-rebuild build)
3. When we decide enough time has passed (maybe one release cycle? Maybe a few?) allow nixpkgs master to take a hard dependency on __structuredAttrs.

@vcunat do you see any problem with this approach?
