From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Sun, 13 Nov 2016 18:18:29 +0000
Message-ID: <19936.c260202328@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-260202328
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed working with the intel drivers.

It's a bit weird how having the vulkan loader installed in your user environment leads to it finding its layers twice, once from your environment and once from its hardcoded install paths. The standard layers are all for debugging right? If so, they seem unlikely to be of interest to people who won't manually install them, so perhaps the hardcoded search path should be removed? Not a blocker, since it should be harmless.
