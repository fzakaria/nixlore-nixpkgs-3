From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a default search path to vulkan-loader
Date: Sun, 19 Feb 2017 18:47:32 +0000
Message-ID: <22990.c280939197@nixpkgs.nixlore.dev>
In-Reply-To: <22990@nixpkgs.nixlore.dev>
References: <22990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22990#issuecomment-280939197
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per my comments on https://github.com/KhronosGroup/Vulkan-LoaderAndValidationLayers/issues/1492 I do not believe the XDG path search constitutes a security issue, though I do not vouch for the loader as a whole. However, I agree that we should make the loader able to find system-wide drivers (and layers) when ran as SUID/SGID. This could be accomplished by patching the loader to search `/run/opengl-driver{,-32}/share`, which seems to indeed be the value of `mesa.driverLink`, when the XDG env vars cannot be read. Unless anyone has any objections I'll draft a PR implementing this.
