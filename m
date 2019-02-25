From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mattermost-desktop: 4.1.2 -> 4.2.0
Date: Mon, 25 Feb 2019 20:10:10 +0000
Message-ID: <56289.c467164164@nixpkgs.nixlore.dev>
In-Reply-To: <56289@nixpkgs.nixlore.dev>
References: <56289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56289#issuecomment-467164164
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace thanks for the review!

I've refactored the phases to use `$out/share/mattermost-desktop`, dropped `lib` and added myself as a maintainer. I excluded the `patchPhase` as well, since shrinking the rpath for the binary makes it not working (I get a SIGTRAP).
