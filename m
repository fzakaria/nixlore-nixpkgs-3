From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android emulator crashes when launched from Android Studio FHS environment
Date: Sat, 16 Nov 2019 16:13:42 +0000
Message-ID: <70844.c554650859@nixpkgs.nixlore.dev>
In-Reply-To: <70844@nixpkgs.nixlore.dev>
References: <70844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70844#issuecomment-554650859
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see the issue has been closed and a PR has been merged over a month ago. Is this going to be fixed automatically in a future version of Android Studio?

Yes, it should already be fixed (except for `19.03` and older channels).

> I'm using the latest one and I got the same error.

@bani the same error as @maxbernyk-vibrato or the error that PR https://github.com/NixOS/nixpkgs/pull/70857 should fix?:
```
Emulator: /home/alapshin/opt/android-sdk/emulator/qemu/linux-x86_64/qemu-system-x86_64: error while loading shared libraries: libnss3.so: cannot open shared object file: No such file or directory
```

In any case the output of `nix run nixpkgs.nix-info -c nix-info -m` and the full log from the Android Emulator (i.e. at least all `Emulator:` messages from the `Event Log` window) would be helpful. And it might also be relevant if this happens with an Intel or AMD CPU as these issues might be hardware dependent.

And feel free to open a new issue if this isn't related to the missing shared library (`libnss3.so`).
