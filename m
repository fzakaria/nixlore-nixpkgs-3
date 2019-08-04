From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Sun, 04 Aug 2019 17:05:13 +0000
Message-ID: <65283.r270506291@nixpkgs.nixlore.dev>
In-Reply-To: <65283@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#pullrequestreview-270506291
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@averelld Sorry I've been less responsive on this than you probably would have liked. A few more issues I'd like to work through.

The easy fix which I think you'll be happy about is my suggestions regarding `perl.withPackages` which can probably eliminate a bunch of code. I should have suggested this before but hadn't read through your PR in as much detail as I have now.

The other big suggested change is to use `buildFHSUserEnv` for the `x2go` users shell (which would replace the need for the `/usr/local/bin` symlinks) if upstream isn't interested in using the `x2go` users `PATH`. Hopefully it won't come to that as the suggestion to use the `x2go` users `PATH` is pretty reasonable.
