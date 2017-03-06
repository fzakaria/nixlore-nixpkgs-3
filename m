From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [RFC] Add lifecycle stages to nixpkgs
Date: Mon, 06 Mar 2017 15:12:29 +0000
Message-ID: <22096.c284423544@nixpkgs.nixlore.dev>
In-Reply-To: <22096@nixpkgs.nixlore.dev>
References: <22096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096#issuecomment-284423544
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous few commits implement a new approach.

The warnings are now collected into both a `warnings.json` file and a `warnings.txt.raw` file. The latter one is printed in the activation script.

I've added the `warnings.json` as well, so that other tools might be able to inspect them.

---

We probably should make `nixos-rebuild` print these warnings, and then pass a flag to the activation script to not print those warnings again.
This would make it possible to see the warning _every_ time you'd switch to a problematic profile, but still prevent printing the same warning twice.
