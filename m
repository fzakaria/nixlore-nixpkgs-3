From: "Shangshui0302" <Shangshui0302@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strata: init at 1.5.0
Date: Thu, 31 Dec 2026 12:42:37 +0000
Message-ID: <570118.c8254286240@nixpkgs.nixlore.dev>
In-Reply-To: <570118@nixpkgs.nixlore.dev>
References: <570118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570118#issuecomment-8254286240
X-GitHub-Login: Shangshui0302
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 570118` Commit: `07d11dc0fbc5c6fc92ff39d8ab755519cc624ab9`
> 
> ### `x86_64-linux`
> ❌ 1 package failed to build:
> * strata
> 
> strata
>    Compiling rune-fx v0.0.1 (https://github.com/anomalyco/rune?rev=13c3fb5fa7fa2832750038710c40b3d07cf7cb9c#13c3fb5f)
>    Compiling rune-kit-core v0.0.1 (https://github.com/anomalyco/rune?rev=13c3fb5fa7fa2832750038710c40b3d07cf7cb9c#13c3fb5f)
>    Compiling strata-platform v0.0.1 (/build/source/crates/strata-platform)
>    Compiling mlua v0.11.6
>    Compiling strata-luau v0.0.0 (/build/source/crates/strata-luau)
>    Compiling rune-kit v0.0.1 (https://github.com/anomalyco/rune?rev=13c3fb5fa7fa2832750038710c40b3d07cf7cb9c#13c3fb5f)
>    Compiling strata-components v0.0.1 (/build/source/crates/strata-components)
>    Compiling strata-app v0.0.1 (/build/source/crates/strata-app)
>    Compiling strata v1.5.0 (/build/source)
>     Finished `release` profile [optimized] target(s) in 19m 32s
> Executing cargoInstallPostBuildHook
> Finished cargoInstallPostBuildHook
> Finished cargoBuildHook
> buildPhase completed in 19 minutes 34 seconds
> Running phase: glibPreInstallPhase
> @nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
> Running phase: installPhase
> @nix { "action": "setPhase", "phase": "installPhase" }
> Executing cargoInstallHook
> cp: cannot create directory '/nix/store/di4fd2iyqma9w9amvd3rfg8a8zca3qkl-strata-1.5.0/share/strata/plugins': No such file or directory

Hi @pbsds, sorry about the build failure! I should have done a full rebuild after my last changes.

When I removed the redundant FileManager1 service file, I overlooked that its installation also created the parent directory needed for the bundled plugins.

I've fixed this in `c6acbdae465f` and verified that both the full build and `nixpkgs-review` pass locally on x86_64-linux.

Could you please take another look when you have a chance? Thanks again for your time and patience!
