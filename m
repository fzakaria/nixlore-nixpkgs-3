From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtetrinet: init at 0.7.11
Date: Thu, 16 Nov 2017 10:28:54 +0000
Message-ID: <31688.c344881212@nixpkgs.nixlore.dev>
In-Reply-To: <31688@nixpkgs.nixlore.dev>
References: <31688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31688#issuecomment-344881212
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warnings are just inconvenient: for example, if someone changes a dependency of gtetrinet and tests all affected packages with nox-review, they may waste some time to check if the warnings are relevant or not, because they are very prominent; and they make any previous output hard to read, because they quickly scroll it away.

I've looked for how other packages deal with grome2.GConf (maybe there is a way to actually install the schemas to avoid the warnings?) and found this variable used here: https://github.com/NixOS/nixpkgs/blob/ef0486b1f91fc9df5a0d92a32765f3aa18be6345/pkgs/applications/misc/guake/default.nix#L50-L52
