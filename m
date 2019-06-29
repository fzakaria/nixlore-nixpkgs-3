From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: Always include /run/opengl-driver(-32)/share in search path.
Date: Sat, 29 Jun 2019 08:43:21 +0000
Message-ID: <62869.c506940399@nixpkgs.nixlore.dev>
In-Reply-To: <62869@nixpkgs.nixlore.dev>
References: <62869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62869#issuecomment-506940399
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Per the upstream PR, searching `/run/opengl-driver` certainly makes more sense than searching `/etc` on NixOS, but that change may reduce the compatibility of nix-built Vulkan programs with non-NixOS platforms. Of course, that's only an issue if they're dumping manifests in a /etc instead of a freedesktop config/data dir like they should be, but IIRC nVidia was doing that.

Looking in `/etc` on non-NixOS would only result in trying to load libraries from the host OS which will not work in the majority of cases, due to libraries not being found (since we don't use the host `ld.so.cache`) and/or conflicts between NixOS and host libraries. Using host libraries is just something we cannot do at the moment. There is some discussion about that in #62177. Actually this hazard still remains due to `XDG_DATA_DIRS` and `XDG_RUNTIME_DIRS` though.
