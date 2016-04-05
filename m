From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Fix gradle on Linux to find libstdc++.so.6 reference.
Date: Tue, 05 Apr 2016 14:26:40 +0000
Message-ID: <14454.c205832687@nixpkgs.nixlore.dev>
In-Reply-To: <14454@nixpkgs.nixlore.dev>
References: <14454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14454#issuecomment-205832687
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the context of the build where you would like this work? Is it using a nix-shell development environment? Can the recommended practice in those cases just be to add a shellHook which sets LD_LIBRARY_PATH appropriately for the native plugin dependencies which the build ends up pulling in?

Running gradle through IDEA, or running gradle from the normal command-line. In either case nix-shell isn't invoked.

It's normal for native gradle plugins to depend on libstdc++, as they're written in C++. It's not normal for them to depend on anything else, as no other libraries can normally be assumed to exist.
