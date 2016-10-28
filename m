From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Fri, 28 Oct 2016 01:14:42 +0000
Message-ID: <19936.c256812563@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-256812563
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Er, rather, your current approach will break if you upgrade your ICD to one that expects a different kernel module interface without rebooting.

The good news is, after temporarily hacking the search path to include `/run/opengl-driver`, the demos actually run for me with this build of the loader and #19918 installed, unlike under #19920. We're close!
