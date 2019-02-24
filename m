From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sun, 24 Feb 2019 19:12:04 +0000
Message-ID: <56227.c466806695@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-466806695
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and another reason we don't want `extra` in `mkOption`: It really doesn't belong there, all the other arguments to `mkOption` keep the option in of itself, without any dependency on anything else, they are self-contained. However an `extra` field would make an option definition dependent on the module it is evaluated in. This not only feels wrong, but might actually give trouble later on (I'm thinking submodules, substSubModules and all that jazz).

The code I gave looks really simple and should accomplish what this PR needs without having to change the module system.
