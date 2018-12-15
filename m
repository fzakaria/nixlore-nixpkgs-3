From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-validation-layers: 1.1.82.0 -> 1.1.85.0
Date: Sat, 15 Dec 2018 20:06:24 +0000
Message-ID: <51672.c447594442@nixpkgs.nixlore.dev>
In-Reply-To: <51672@nixpkgs.nixlore.dev>
References: <51672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51672#issuecomment-447594442
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to advance this as it was intended primarily as a usability improvement since I had trouble making the existing packaging work. There is a reasonable argument that this constellation of packages -- vulkan-loader, vulkan-headers, glslang, spirv-tools, spirv-headers, and probably others -- should be reconsidered given the way upstream cuts releases. Namely, upstream effectively treats everything as a submodule, but doesn't use the native git mechanisms for doing so. 

It might make sense, then, for nixpkgs to move dependencies into the packages that require them (either as `let` bindings or separate `.nix` files in, e.g., the `vulkan-validation-layers` directory) rather than placing particular revisions into the `nixpkgs` name space. We would probably want to take care that things like `vulkan-headers` and `vulkan-loader` not exist at multiple distinct revisions across nixpkgs, but we can hope that the relevant `known_good.json` won't demand that.

I'm not going to make a sweeping change as I don't know if there is a broader willingness to do so, and everything other than the validation layers was already working fine. But it seems that this PR is stuck on the derivation naming objection until someone does the necessary refactoring.

I'll try to find a home for the usability changes on NUR or somewhere so anyone else wanting to use the validation layers can have an easier time.
