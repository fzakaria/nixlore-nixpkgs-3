From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: 1.0.26.0 -> 1.0.39.1
Date: Mon, 30 Jan 2017 17:38:46 +0000
Message-ID: <22284.c276131308@nixpkgs.nixlore.dev>
In-Reply-To: <22284@nixpkgs.nixlore.dev>
References: <22284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22284#issuecomment-276131308
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood We gain simplicity -- we don't need to set environment variables and things just work. This is important for example for FHS chrootenvs but generally I think we want to keep away from global environment variables as much as possible -- hardcoded values are better in cases of well-known paths.

Manifests in `/sw/share` seem worse to me because then we 1) need to install Vulkan drivers via `systemPackages` while we use `hardware.opengl.{package,extraPackages}` for OpenGL/OpenCL/VDPAU/VA-API now; 2) need additional effort to work with multilib.
