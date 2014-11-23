From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildEnv: Check the content of colliding paths.
Date: Sun, 23 Nov 2014 22:05:06 +0000
Message-ID: <5096.c64137083@nixpkgs.nixlore.dev>
In-Reply-To: <5096@nixpkgs.nixlore.dev>
References: <5096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5096#issuecomment-64137083
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: It doesn't change anything in regards to nixos-rebuild, because whenever ignoreCollisions is active, this will still ignore collisions the same way.

However, one particular thing could be done better: If ignoreCollisions is true, skip the content check entirely. Fixing...
