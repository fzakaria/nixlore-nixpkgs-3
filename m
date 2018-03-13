From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Tue, 13 Mar 2018 18:18:07 +0000
Message-ID: <36881.c372767219@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372767219
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I consider all of the pros rather philosophical than pragmatic, let me argue:

> Smaller closure size when not using PulseAudio, much smaller closure size when not running either of PulseAudio, SystemD.

```
2.0M    /nix/store/7h0knqy0dix89i9i1zf2k6yybn5s4rjz-libpulseaudio-10.0
```

Relative size to the closure size of any running system I'd start elsewhere if closure size was to be improved. 2MB is marginally small.

> You can't statically link against libcardiacarrest by accident, unlike the vanilla libpulseaudio (SDL did this before, see #36377).

That code had `"--disable-pulseaudio-shared"` - I wouldn't consider this an accident. The code instructed to do so.

> Hence, libpulseaudio is no longer an ethical and security liability (see https://github.com/oxij/libcardiacarrest/blob/master/README.org for the case against libpulseaudio).

In that README I see lots of accusations, but no solid proofs about the software as unethical or unpatched.

> Since it's a different implementation, it makes some buggy software crash sometimes. Which is good.

We try to package software so it doesn't crash, while I see benefit in crashing software as a QA, that's not the desired outcome of our work as Linux distribution.
