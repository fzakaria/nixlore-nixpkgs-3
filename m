From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ili2c: init at 5.0.0
Date: Wed, 17 Jul 2019 10:01:19 +0000
Message-ID: <56893.c512189117@nixpkgs.nixlore.dev>
In-Reply-To: <56893@nixpkgs.nixlore.dev>
References: <56893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56893#issuecomment-512189117
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @das-g Can you please fix the `darwin` issue if you have the ability to, or update `platforms` accordingly?

(I didn't update `platforms` in the previous changes to this PR, because I speculated it _might_ work by now, be it due to changes to NixPkgs, due to the change to ili2c 5.0.0 or changes to the automated build infrastructure that might have happened since the build attempt before that.)

Changed to linux-only with https://github.com/NixOS/nixpkgs/compare/e744ea36c228bfba184df3977849885a811eb819..c8c751aca277ae4c2f3de5efd32493d8095a819e

I'd _like_ to have it work for all platforms and think that should be possible for a pure-Java application like this seems to be. However I don't have any device with macOS so I cannot examine the build locally, and I have no idea what goes wrong there. (It seems to look for the JAR in a different directory than where it built it, **but why**?)
