From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: 1.0.26.0 -> 1.0.39.1
Date: Mon, 30 Jan 2017 16:45:03 +0000
Message-ID: <22284.c276115396@nixpkgs.nixlore.dev>
In-Reply-To: <22284@nixpkgs.nixlore.dev>
References: <22284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22284#issuecomment-276115396
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After yet more thought, even if the patch gets accepted upstream we'd still need to redefine `EXTRASYSCONFIDR` to point to `mesa_noglu.driverLink` -- otherwise one needs `XDG_DATA_DIRS` to point to `/run/opengl-driver{,32}` for Vulkan to work correctly on NixOS, which seems a bad idea to me.
