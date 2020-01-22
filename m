From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Wed, 22 Jan 2020 14:59:18 +0000
Message-ID: <76653.c577221813@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-577221813
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct that ieee appears to be a built in thing and not just a standard library thing. I worry that passing in a fixed ghc might be confusing if someone tries to use the ghc in their environment, especially so if they require extra haskell dependencies. I might rework `agda.withPackages'` so that someone can pass in a ghc derivation and put a note in the documentation. If there is precedent for adding patches then this could be done though the next version of agda *should* be out very soon (as in before the end of the month I believe)
