From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: Always include /run/opengl-driver(-32)/share in search path.
Date: Fri, 28 Jun 2019 23:51:10 +0000
Message-ID: <62869.c506907498@nixpkgs.nixlore.dev>
In-Reply-To: <62869@nixpkgs.nixlore.dev>
References: <62869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62869#issuecomment-506907498
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I wrote that code. The idea was that `XDG_DATA_DIRS` is the authoritative way to find manifests, but we still want to make a good effort to do the right thing when suid precludes inspecting environment variables. It wasn't clear that this was a vulkan-specific problem, and setting XDG variables for `/run/opengl-driver` rather than hard-wiring the search path into the driver solves the general case.

Per the upstream PR, searching `/run/opengl-driver` certainly makes more sense than searching `/etc` on NixOS, but that change may reduce the compatibility of nix-built Vulkan programs with non-NixOS platforms. Of course, that's only an issue if they're dumping manifests in a /etc instead of a freedesktop config/data dir like they should be, but IIRC nVidia was doing that.
