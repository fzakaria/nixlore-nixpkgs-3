From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Sun, 17 May 2020 11:00:29 +0000
Message-ID: <87903.c629779062@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903#issuecomment-629779062
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> though I am not sure how you would plan on generating build instructions based on the data

I can see three ways:

1. PR to the library itself that gets rid of the `make` script. Gives the cleanest solution, but is the most effort, may yield friction with the library maintainers, and is often not feasible.
2. That information needs to be encoded by hand in `package-index`, but I don't know how. @jonaprieto how would you deal with that situation?
3. Allow to override the `buildPhase` in `nixpkgs`.

I think there are not enough Agda libraries out there in order to try and detect the build strategy automatically. Probably it's going to be option 3., since it's easiest and also quite stable and versatile.
