From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: add libstdc++ for Minecraft 26.1
Date: Mon, 28 Dec 2026 10:29:36 +0000
Message-ID: <608377.r6529071564@nixpkgs.nixlore.dev>
In-Reply-To: <608377@nixpkgs.nixlore.dev>
References: <608377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608377#pullrequestreview-6529071564
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arch-fan Could you share the exact error log and which JDK you used?

I tested Minecraft 26.1 directly with `hmcl` 3.17.3 (without this PR) on NixOS 26.11 `x86_64-linux`. Even though the bundled `org.lwjgl:lwjgl-openal:3.4.1:natives-linux` (`libopenal.so`) has `NEEDED:
[libstdc++.so.6]` with no `RPATH`/`RUNPATH`, and `gcc-*-lib/lib` is not in `LD_LIBRARY_PATH`, it initializes fine with the nixpkgs OpenJDK 25 bundled in `hmcl`:

`latest.log`:
```
[19:23:55] [Render thread/INFO]: OpenAL initialized on device Dummy Output
[19:23:55] [Render thread/INFO]: Sound engine started
```
`/proc/<pid>/maps` shows both the bundled `~/.minecraft/versions/26.1/natives-linux-x86_64/libopenal.so` and `/nix/store/...-gcc-16.2.0-lib/lib/libstdc++.so.6.0.36` loaded (because `libjvm.so` in nixpkgs' OpenJDK 21/25 already dynamically links `libstdc++.so.6`).

If you hit this with an external/non-nixpkgs JDK that doesn't dynamically link `libstdc++.so.6`, adding `lib.getLib stdenv.cc.cc` makes sense. In that case, it might be worth noting that in the comment/PR description.
