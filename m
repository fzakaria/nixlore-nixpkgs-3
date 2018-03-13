From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Tue, 13 Mar 2018 18:43:57 +0000
Message-ID: <36881.c372775724@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372775724
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Relative size to the closure size of any running system I'd start elsewhere if closure size was to be improved. 2MB is marginally small.

```shell
$ du -csh $(nix-store -qR /nix/store/censored-libpulseaudio-11.1)
1.7M    /nix/store/censored-fftw-single-3.3.7
76K	/nix/store/censored-speexdsp-1.2rc3
36K	/nix/store/censored-libogg-1.3.3
556K	/nix/store/censored-flac-1.3.2
1.0M	/nix/store/censored-libvorbis-1.3.5
528K	/nix/store/censored-libsndfile-1.0.28
120K	/nix/store/censored-libICE-1.0.9
40K	/nix/store/censored-libSM-1.2.2
36K	/nix/store/censored-libXau-1.0.8
32K	/nix/store/censored-libXdmcp-1.1.2
1.4M	/nix/store/censored-libxcb-1.12
3.1M	/nix/store/censored-libX11-1.6.5
428K	/nix/store/censored-dbus-1.10.24-lib
2.0M	/nix/store/censored-libpulseaudio-11.1
```

That's without `/nix/store/censored-systemd-237-lib` and its deps (and without the GNU bloat).

> That code had `"--disable-pulseaudio-shared"` - I wouldn't consider this an accident. The code instructed to do so.

I don't understand you argument here. Please, elaborate.

> In that README I see lots of accusations, but no solid proofs about the software as unethical or unpatched.

That README links to an accompanying `src/pulse.c` which is full of smug comments about those accusations. Did you read that one?

>> Since it's a different implementation, it makes some buggy software crash sometimes. Which is good.
>
> We try to package software so it doesn't crash, while I see benefit in crashing software as a QA, that's not the desired outcome of our work as Linux distribution.

Right, hence the next list item in the OP and "Request For Testing" in the topic.
