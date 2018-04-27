From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocketchat-2.10.5: initial commit
Date: Fri, 27 Apr 2018 17:28:38 +0000
Message-ID: <39604.c385039429@nixpkgs.nixlore.dev>
In-Reply-To: <39604@nixpkgs.nixlore.dev>
References: <39604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39604#issuecomment-385039429
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emmanuelrosa that's the warning I mentioned. The electron-updater is trying to write into this file and check for newer versions. But the app works completely despite of this error messages, and if theey weren't there, we would have electron trying to mutate the nix-store artifacts. So to bypass this, we would have to build the app for ourselves, and I guess for all the node_modules, it's going to be hell writing sha256 for all of it. If there's an example project that does that, I could do that, remove in the source code electron updater and try to make it work without it.

As for the name, I didn't think about the server package. But from utilitarian point of view, typing the extra `-desktop` seems annoying when you take into account that most people are going to start the client way more often and regularly than the server module. The binary itself from the debian package was names rocketchat, I doubt the RocketChat project would have named the server module the exact same name.

```
not an ELF executable
```
probably a result from the find command, I c/p it from the slack derivation, I could be more specific of what library modules needs to be modified.
