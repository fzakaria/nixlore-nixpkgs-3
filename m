From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime-merge: init at 1107
Date: Wed, 10 Apr 2019 18:36:18 +0000
Message-ID: <58994.c481811502@nixpkgs.nixlore.dev>
In-Reply-To: <58994@nixpkgs.nixlore.dev>
References: <58994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58994#issuecomment-481811502
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Factoring out Sublime packages into a common expression can wait to future pull requests. However, I would like to see all the non-Merge-specific deviations from the Text expression to be applied there as well, in order to make the future unification easier. Basically, we want a minimal `git diff --no-index pkgs/applications/editors/sublime/3/common.nix pkgs/applications/version-management/sublime-merge/common.nix`.

@jtojnar I've added a commit that updates the sublime3 and sublime-merge common.nix files to better reflect their shared structure. If you run `git diff --no-index pkgs/applications/editors/sublime/3/common.nix pkgs/applications/version-management/sublime-merge/common.nix` it now has a minimal set of diffs that more accurately reflects the necessary build differences between the two packages. Incidentally this also fixes a bug in sublime3 where the icon files where not being linked to the proper directory preventing the desktop environment from displaying their custom icons.
