From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scons: 3.0.2 -> 3.0.3
Date: Wed, 09 Jan 2019 12:44:20 +0000
Message-ID: <53685.r190705899@nixpkgs.nixlore.dev>
In-Reply-To: <53685@nixpkgs.nixlore.dev>
References: <53685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53685#pullrequestreview-190705899
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey @dtzWill, thanks for your PR but please note that this is a build system and not a simple package, this means it should be tested extensively (incl. all rebuilds it causes) before changing the default. Especially `scons` often contains regressions (especially `3.0.0` broke 25-50% of the rebuilds, IIRC).

Also: Please include a reference to the changelog in the commit message, like in https://github.com/NixOS/nixpkgs/commit/d376ffe767be6b4d89339687b6c0f856c4b79c19.

And it would help if you cc me explicitly (unfortunately I do not get a notification if the commit is referenced), as I nearly missed this PR.
