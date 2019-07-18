From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build iris
Date: Thu, 18 Jul 2019 08:33:53 +0000
Message-ID: <65017.c512720547@nixpkgs.nixlore.dev>
In-Reply-To: <65017@nixpkgs.nixlore.dev>
References: <65017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65017#issuecomment-512720547
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this change will work. I don't know meson's build language semantics exactly, but it looks like it overrides the list of drivers completely, if `auto` is included in the list... https://gitlab.freedesktop.org/mesa/mesa/blob/master/meson.build#L142

EDIT: Ref: https://github.com/NixOS/nixpkgs/pull/63912 <- this PR removed the logic to determine which drivers to build. I guess we would have to reinstate most of that in order to build `iris`. It would be nice if upstream would allow `["auto" "iris"]` as a way to say "build defaults + iris" but my test build indicates that is not how it works currently.

EDIT2: I'm going to try and patch the `meson.build` to see if I can get it to add the defaults to the list of gallium drivers instead of replacing the list, thus allowing auto+extras. Not sure though, since `auto` will still be in the list of drivers and presumably there's not actually a gallium driver named 'auto' to build...
