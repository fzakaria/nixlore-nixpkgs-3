From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't create new project with Stack
Date: Mon, 27 Aug 2018 08:12:52 +0000
Message-ID: <45652.c416150393@nixpkgs.nixlore.dev>
In-Reply-To: <45652@nixpkgs.nixlore.dev>
References: <45652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45652#issuecomment-416150393
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`release-18.03` follows LTS-10.x, so we should not update default versions in `hackage-packages.nix` beyond what the latest version of LTS-10.x mandates, or we might break builds of our user's projects. We can add all those missing versions as versioned attributes, without changing the defaults, and add a bunch of overrides to `stack` to use the newer versions. That would work, but it's a bit of an effort to configure, build, and test.
