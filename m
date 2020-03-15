From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Sun, 15 Mar 2020 17:00:11 +0000
Message-ID: <80528.c599236808@nixpkgs.nixlore.dev>
In-Reply-To: <80528@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-599236808
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note https://github.com/luvit/luv/pull/464. I've been looking into a broader fix for lua + cmake. The best fix is adding cmake variables to the generated luarocks, which suggests either parsing "$cmakeFlags" to remove the `-D` prefixes or relying on structured attributes https://discourse.nixos.org/t/structured-cmakeflags-attrs/6261 which may take some time. Meanwhile we need some faster fix if the build is broken on macos. I am not sure this makes things simpler (+87 −32) I would rather see a one-liner but I dont use mac so if that works... xD
