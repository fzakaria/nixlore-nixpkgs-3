From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord-phoenix{,-canary,-development,-ptb,-stable}: init
Date: Sat, 12 Dec 2026 09:53:28 +0000
Message-ID: <600743.c7649480644@nixpkgs.nixlore.dev>
In-Reply-To: <600743@nixpkgs.nixlore.dev>
References: <600743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600743#issuecomment-7649480644
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212095328.0bW2UGCvmfEKGHtyj6ByNjT58dF3ZJas_jWJFJV6BnE@z>

> I've tested it, works well. Also, since it's being rolled out to Nitro users and (new) users who haven't claimed a Nitro free trial yet, I think getting this out as discord-phoenix makes more sense. I would rather not have the legacy discord reach a new stable release tho, discord-phoenix should be the default pkgs.discord as soon as possible. It sounds to me like discord will make the new client the default in less than a month and the legacy client would likely be dropped pretty fast.

Yeah, I was initially thinking of bolting Phoenix onto `pkgs/by-name/di/discord`, but given how different the two clients are and how little we'd actually get out of sharing the packaging logic, I figured it'd make more sense to keep Phoenix in its own directory for now

Once Discord starts shipping Phoenix as the default client to everyone, we can just move it over to `pkgs.discord` and either move the Electron client to something like `discord-electron` or `discord-legacy` if they plan on supporting it for a while longer, or drop it entirely depending on what Discord ends up doing
