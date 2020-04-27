From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Mon, 27 Apr 2020 15:50:21 +0000
Message-ID: <84117.c620071304@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-620071304
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Could NOT find Perl (missing: PERL_EXECUTABLE)
Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE)
```
Looking around the codebase, it does not look like they use Doxygen for documentation (possibly a leftover from Citra? They originally forked from that). They do have a doxyfile, which also contains the only reference to perl. I think it's used as an dependency for just that.

`AudioUnit/AudioUnit.h` and `audioclient.h` seem to be Windows only, we don't need those. 
`SLES/OpenSLES.h` and `android/log.h` seem to be Android only, we don't need those either.

When using the version of `boost` in nixpkgs instead of their external, [the program fails to compile](https://gist.github.com/IvarWithoutBones/25107501fe1c081a77e20b04bb44deff). I think this is because they're using [a fork](https://github.com/yuzu-emu/ext-boost).

It won't even detect `unicorn-emu` from nixpkgs, cmake complains about not being able to find it wether we include it or not. (Possibly also because they use [a fork](https://github.com/yuzu-emu/unicorn)? Not sure). 

I've added `libpulseaudio`, `libjack2`, and `sndio`.
