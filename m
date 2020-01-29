From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan has stopped working altogether (amdgpu?)
Date: Wed, 29 Jan 2020 22:39:33 +0000
Message-ID: <78657.c579995306@nixpkgs.nixlore.dev>
In-Reply-To: <78657@nixpkgs.nixlore.dev>
References: <78657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78657#issuecomment-579995306
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping! That's certainly an interesting failure, and my cold guess is that the driver isn't getting installed correctly, and is triggering a bug in vulkaninfo or the vulkan loader, which we should identify and upstream a fix for. Could you try with #78746, and if it repros, get a backtrace from a debug build?
