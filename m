From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway-beta: init at 1.0-beta1
Date: Tue, 23 Oct 2018 17:11:58 +0000
Message-ID: <48829.c432336536@nixpkgs.nixlore.dev>
In-Reply-To: <48829@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829#issuecomment-432336536
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you mind creating a new file beta.nix (or something similar) for Sway 1.0? In general it is a good idea to avoid redundancy but in this case we don't need to maintain 0.15.x for long and the build system changed. IMO it would therefore be cleaner to use a separate file (even though there will be some redundancy).

Sure thing, working on it.

> Instead of Git (not required) you can use the following: mesonFlags = [ "-Dsway-version=${version}" ];. And the build workflow for the man pages changed as well (they now require scdoc). You can have a look at https://github.com/primeos/nixpkgs-primeos/blob/master/default.nix#L75 if you want (it's probably not perfect, as I didn't check if all dependencies are still required (etc.), but it works).

Did that in 7307d80
