From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-volk: hardcode libvulkan path
Date: Tue, 15 Dec 2026 18:06:22 +0000
Message-ID: <599872.c7744875843@nixpkgs.nixlore.dev>
In-Reply-To: <599872@nixpkgs.nixlore.dev>
References: <599872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599872#issuecomment-7744875843
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should probably check for other things that add libvulkan to rpath because of this?

`bb-launcher`, `vulkan-tools` and `webkitgtk_6_0` are the only in-tree consumers of `vulkan-volk`. Apart from `bb-launcher`, there is nothing to clean up.

`vulkan-tools` does put `vulkan-loader` on its rpath, but that seems to be for its own `dlopen`:
https://github.com/search?q=repo%3AKhronosGroup%2FVulkan-Tools+dlopen%28%22libvulkan.&type=code

because it doesn't use `volk` anymore:  https://github.com/KhronosGroup/Vulkan-Tools/commit/682e42f7ae70a8fadf374199c02de737daa5c70d as @kilyanni mentioned. I will drop `vulkan-volk` from its inputs in a separate PR.
