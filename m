From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnet-stage0-sdk (`aarch64-linux`)
Date: Thu, 17 Dec 2026 20:40:12 +0000
Message-ID: <603842.c7820276192@nixpkgs.nixlore.dev>
In-Reply-To: <603842@nixpkgs.nixlore.dev>
References: <603842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603842#issuecomment-7820276192
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the `dotnet-stage0-vmr` outputs for .NET 10 and 11 on `aarch64-linux`. The SDK and `Private.SourceBuilt.Artifacts` are missing from cache.nixos.org, but both are present at the exact same store paths on nix-community.cachix.org.

For .NET 11, that's [446 MB](https://cache.nixos.org/qc21xrqdcn0jxxgj87g0czl2595mfh6h.narinfo) vs [3.21 GB](https://nix-community.cachix.org/qc21xrqdcn0jxxgj87g0czl2595mfh6h.narinfo) unpacked.

The [.NET 11 build log](https://cache.nixos.org/log/cqmnxp0x0pl2q0bqa8gf17fbfv561al2-dotnet-stage0-vmr-11.0.0.drv) stops at the same point as .NET 10. I couldn't tell why, but I'd suggest printing `artifacts/log/Release/sdk/sdk.log` and failing the build if the SDK tarball is missing.
