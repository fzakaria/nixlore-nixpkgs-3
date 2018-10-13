From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook skips position-independent executables
Date: Sat, 13 Oct 2018 22:43:59 +0000
Message-ID: <48330.c429581417@nixpkgs.nixlore.dev>
In-Reply-To: <48330@nixpkgs.nixlore.dev>
References: <48330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48330#issuecomment-429581417
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tadfisher: Actually, executables can *also* be shared libraries at the same time (eg. `libc.so.6` and I'm doing exactly that in my [recent project](https://github.com/nixcloud/ip2unix) as well), so the only thing that distinguishes them is an `.interp` section (except if statically linked of course). So I guess it's a better idea to just look for `.interp` in `isExecutable` instead of what we currently do. At least if I don't miss something, this should be the most reliable way, after all what we want to do with executables is to patch the `.interp` section.

If nobody else sends a PR in the meantime, I'm going to fix this next week.

As for `autoPatchelfFile` it's a bit more difficult, because it needs to be run after the normal `patchelf` hook, so it might be necessary to add `postPhases`.
