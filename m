From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add packages for a number of fonts.
Date: Thu, 19 Mar 2015 21:50:47 +0000
Message-ID: <6793.c83772833@nixpkgs.nixlore.dev>
In-Reply-To: <6793@nixpkgs.nixlore.dev>
References: <6793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6793#issuecomment-83772833
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now force-pushed an updated commit which no longer contains a `fonts` set. Instead the derivations are placed as attributes directly in all-packages.nix (together with existing fonts packages). I still am uncertain about the fontconfig configs, though. Would it be sufficient for now to have a boolean argument to the expression that enables/disables installation of the aliases? That is, something like `comic-relief.override { enableAlias = false; }` would not install the "Comic Sans MS" alias.
