From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Fri, 17 Apr 2015 07:30:29 +0000
Message-ID: <7357.c93934180@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-93934180
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas thanks for the feedback. Ok I won't force-push. Yes using gnome3_16 in packageOverrides is the right thing to do. About gnome icon, either you also do a package override as you did, or otherwise I've added a icon-themes attribute to gnome. It's used for the nixos service, but it can be used as well by every other package.

It could be used like this: `buildInputs = [ ... ] ++ gnome3.icon-themes`. I'm thinking however of having a single derivation instead of a list, so `buildInputs = [ ... gnome3.icon-theme ]`, and for gnome 3.12 let gnome-icon-theme-symbolic propagate gnome-icon-theme so that's a single derivation to add to buildInputs.

I'm testing it on virtualbox and works fine, no crashes.
