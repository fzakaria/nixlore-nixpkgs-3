From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbor: init at 1.0.0
Date: Fri, 04 Jan 2019 13:00:19 +0000
Message-ID: <53402.c451437437@nixpkgs.nixlore.dev>
In-Reply-To: <53402@nixpkgs.nixlore.dev>
References: <53402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53402#issuecomment-451437437
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation has an enabled check phase, but doesn't execute any tests which happens most likely because the PyPI tarball has its tests excluded. Can you please check if you manage to get the tests running in the build (and switch to the `git` source) or disable the checkPhase using `doCheck = false;` and leave a comment why :)
