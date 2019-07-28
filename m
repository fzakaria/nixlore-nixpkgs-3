From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Prebuild /etc/passwd and /etc/group if possible
Date: Sun, 28 Jul 2019 14:37:35 +0000
Message-ID: <64594.c515768049@nixpkgs.nixlore.dev>
In-Reply-To: <64594@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594#issuecomment-515768049
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you didn't mention anything about wanting to use this for static disk images before. I've never done anything with those, but I assume the point is that you can do something like mount the whole thing ro and have it work like that? That is a much better benefit for this than just the tiny closure size decrease.

So your intention is to rid your NixOS of `activationScripts` and replace them all with things that can be set up statically (like `systemd.tmpfiles`?). And the users is one thing that can't work like that due to it being dynamic, *unless* you make all users have a static uid (the same for groups). That right?
