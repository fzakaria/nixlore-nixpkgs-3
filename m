From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs module: Clean up platform options
Date: Fri, 06 Apr 2018 16:49:05 +0000
Message-ID: <38485.c379311357@nixpkgs.nixlore.dev>
In-Reply-To: <38485@nixpkgs.nixlore.dev>
References: <38485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38485#issuecomment-379311357
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This isn't just for cross compilation. If you want to do one of 1) Specify alternative libc 2)Specify exact ARM version

Renaming stuff is not at all necessary for doing that. Setting ARM version is already possible by doing `nixpkgs.system = "armv6l-linux";` or `nixpkgs.system = "armv7l-linux";`. And fine-tuning the platform options was already possible a long ago like this: 
https://github.com/NixOS/nixpkgs/blob/16.03/nixos/modules/installer/cd-dvd/system-tarball-fuloong2f.nix#L159

> what I hope is a deprecation of system.

I consider this a bad idea.
