From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Limited documentation on the dotnet/mono framework
Date: Tue, 22 Feb 2022 16:22:11 +0000
Message-ID: <28294.c1047968885@nixpkgs.nixlore.dev>
In-Reply-To: <28294@nixpkgs.nixlore.dev>
References: <28294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28294#issuecomment-1047968885
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does this work with fetchNuget functionality?

It doesn't use `fetchNuget` right now, instead we create our own nix-based lockfile containing version information and hashes for all nuget dependencies instead of fetching them manually.

> Are there easy ways to convert already publish Nuget packages (such as global tools)?

You could set the [`packNupkg`](https://nixos.org/manual/nixpkgs/unstable/#packaging-a-dotnet-application) attribute if you can compile it from source, but installing it as a dotnet tool might take a bit more effort. We currently don't have any setup in place for it, although I do plan to get on that in the future. Would you mind sharing what tool you need, and how you would like to use it? I'd be happy to test it while adding the functionality to install global tools to `buildDotnetModule`. 

> Apologise ahead of time, I am not too familiar with Nix itself

No need to apologise! Always feel free to ask any questions :blush:

Knowing what functionality the community needs is very benefitial for developing our dotnet framework, I'd heavily encourage anyone to open up an issue and tag me if you have any requests or questions.
