From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Fri, 28 Oct 2016 00:44:58 +0000
Message-ID: <19936.c256808853@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-256808853
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The loader needs to be further patched to look in `/run/opengl-driver/` or `/run/opengl-driver-32` (depending on target arch) for the ICD json and library, and probably for all the other types of components as well. My understanding is that this is preferred over sticking the ICD and associated data in the usual data dirs because it ensures drivers don't fall out of sync with the live kernel when the system is updated without a reboot. In https://github.com/NixOS/nixpkgs/pull/19920 I accomplished this by replacing all occurrences of `"/usr/"` with the architecture-appropriate driver path in `vk_loader_platform.h`.

Have you had any success actually running a vulkan rendering demo yet?
