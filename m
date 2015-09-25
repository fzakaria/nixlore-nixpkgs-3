From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meteor: init at 1.2.0.1
Date: Fri, 25 Sep 2015 19:06:50 +0000
Message-ID: <10064.c143325048@nixpkgs.nixlore.dev>
In-Reply-To: <10064@nixpkgs.nixlore.dev>
References: <10064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10064#issuecomment-143325048
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be clear, the build itself does _not_ download binaries (I build everything in a chroot). However, running `meteor` _might_, depending on your configuration and what packages you've already fetched. This is no different than, say, `node`/`npm` where we purely fetch dependencies and register them in the right places, but that of course doesn't stop one from using it imperatively when neaded (e.g. `nix-shell -p nodejs --comand "npm install"`).

To recap, this PR is akin to adding `nodejs`, before tackling the `buildNodePackage` infrastructure at some later point.
