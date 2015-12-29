From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Require libstdc++.so.6
Date: Tue, 29 Dec 2015 16:48:00 +0000
Message-ID: <11915.c167828399@nixpkgs.nixlore.dev>
In-Reply-To: <11915@nixpkgs.nixlore.dev>
References: <11915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11915#issuecomment-167828399
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, to not lose perspective:
- Grab existing Gradle binary from Github, build `libnative-platform` with it (this is platform-dependent and will need to be specific to Linux/Darwin respectively)
- Use `patchelf` to point the newly built `libnative-platform.so` at `${stdenv.cc.cc}/lib/libstdc++.so.6`
- Build Gradle from source (it comes with a wrapper to build itself)
- Convince Gradle to look at our new `libnative-platform.so` rather than the one it tries to place in `$HOME` (this will probably be part of the Gradle build itself, to provide it with the native-platform dependency rather than having it be resolved against Maven Central)

That should make for a nice build chain and solve the issue, correct?!
