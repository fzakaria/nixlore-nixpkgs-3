From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove PKG_CONFIG_PATH from profileRelativeEnvVars
Date: Wed, 19 Aug 2015 21:15:13 +0000
Message-ID: <9339.c132787295@nixpkgs.nixlore.dev>
In-Reply-To: <9339@nixpkgs.nixlore.dev>
References: <9339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9339#issuecomment-132787295
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I think it is up to _each user_ to decide what should be in his/her profile. In my opinion, NixOS should make programs just work, if possible, in any configuration/profile. Especially not intentionally cripple some programs because it can be considered "bad style" to use them this or that way. If we are to dictate, do it user friendly, with an assert + message.

Btw, most problems I've come across with broken libraries are due to broken pkg-config files. Otherwise it works fine, in my experience. Of course, I don't build complex stuff in such environments... (And I really do appreciate what nix has to offer in environment isolation etc. It's just different tools for different tasks.)

Here is a use case.
From time to time, I work a lot with Buildroot and Linux source trees. For this I need pkg-config and some other deps. Now, I can define a shell.nix file and enter the development environment every time I'm going to do some work. But what if that is _all I do_ on that machine for weeks? Entering nix-shell suddenly becomes a pointless chore. I'd save a lot of time by putting all deps into my profile and be done with it. (If something requires a clean environment, there is always `nix-shell --pure` or `nix-build`.)

Sure, I can put PKG_CONFIG_PATH back on my system. But I do care about defaults and useability. And like I said above, intentionally breaking a tool is a terrible way to say it's "discouraged".
