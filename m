From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-volk: hardcode libvulkan path
Date: Tue, 15 Dec 2026 15:09:24 +0000
Message-ID: <599872.c7739538408@nixpkgs.nixlore.dev>
In-Reply-To: <599872@nixpkgs.nixlore.dev>
References: <599872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599872#issuecomment-7739538408
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW some other packages are doing the same `substituteInPlace` on their vendored volk:

https://github.com/NixOS/nixpkgs/blob/39b5f66b5e5b20ccd09f8bb68dfb44126068fe94/pkgs/by-name/xe/xemu/package.nix#L139-L140

https://github.com/NixOS/nixpkgs/blob/39b5f66b5e5b20ccd09f8bb68dfb44126068fe94/pkgs/development/tools/godot/common.nix#L544-L547

so this seems sensible to me.

Somewhat tangential, but afaict, `vulkan-tools` seems to actually no longer need volk, so many of these rebuilds are basically no-ops
