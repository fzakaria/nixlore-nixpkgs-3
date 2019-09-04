From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulkan and vulkan-headers are out of sync
Date: Wed, 04 Sep 2019 15:12:37 +0000
Message-ID: <67919.c527946610@nixpkgs.nixlore.dev>
In-Reply-To: <67919@nixpkgs.nixlore.dev>
References: <67919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67919#issuecomment-527946610
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A follow up:

Merging the checking out vulkan files (`/pkgs/tools/graphics/vulkan-tools/default.nix`, `/pkgs/development/library/vulkan-{headers,loader}`, and `/pkgs/development/tools/vulkan-validation-layers/default.nix`) from e540073 sadly did not fix my build issues. It's possible that something else is causing the issue but I'm doubting it.

I get a trace message `warning: types.string is deprecated ...` and hang for 3 minutes at which point `nix-build` is terminated.

I wound up removing anything that had `vulkan` dependencies and was able to rebuild. Bummer though.
