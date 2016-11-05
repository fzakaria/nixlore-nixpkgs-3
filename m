From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Sat, 05 Nov 2016 18:29:53 +0000
Message-ID: <19936.c258631759@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-258631759
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I think searching `/run/booted-system` does not make sense, because that contains the complete system, so if you e.g. update a normal layer, both the updated and old versions would show up in the search, whereas only showing the updated version would be correct. Only components of the driver should be pinned to the booted system (and furthermore should not become visible when updated until a reboot), and that's what `/run/opengl-driver` accomplishes.
