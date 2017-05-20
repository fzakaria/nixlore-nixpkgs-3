From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hss: init at 1.0.1
Date: Sat, 20 May 2017 12:15:34 +0000
Message-ID: <25936.c302869533@nixpkgs.nixlore.dev>
In-Reply-To: <25936@nixpkgs.nixlore.dev>
References: <25936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25936#issuecomment-302869533
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a couple of things, but it looks like bundlerEnv doesn't support most of the normal phases and overrides. The only extra commands you can run are postBuild, at which point the files are already in place behind the ruby versions. So any code I place in a postInstall/postPatch doesn't get executed at all.

Replacing ssh here doesn't seem to be as easy I first thought. I can see a few examples in nixpkgs where bundlerEnv is tied into a stdenv.mkderivation, so I think I might refer to them to see what they did.
