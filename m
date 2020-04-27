From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] p4v: 2017.3.1601999 -> 2020.1.1946989
Date: Mon, 27 Apr 2020 11:13:00 +0000
Message-ID: <86078.c619913437@nixpkgs.nixlore.dev>
In-Reply-To: <86078@nixpkgs.nixlore.dev>
References: <86078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86078#issuecomment-619913437
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the p4v tools actually have this version stored in them, e.g.:
```
$ objdump -T ../bin/p4merge.bin | grep _ZNSt20bad_array_new_lengthD1Ev
0000000000000000      DF *UND*	0000000000000000  Qt_5        _ZNSt20bad_array_new_lengthD1Ev
```

And their shipped copies of the Qt libraries seem to provide the symbol:
```
$ objdump -t libQt5Gui.so.5 | grep _ZNSt20bad_array_new_lengthD1Ev
000000000049df60 g     F .text	0000000000000013              _ZNSt20bad_array_new_lengthD1Ev
```

However, the Qt libraries in my nix store don't provide the symbol:
```
$ objdump -t /nix/store/prn6sy8qlgppg3yzb16c7vng2fya1axq-qtbase-5.12.7/lib/libQt5Gui.so | grep _ZNSt20bad_array_new_lengthD1Ev
```

Can we somehow patch the p4v binaries to remove the `version Qt_5` requirement of the symbol so that it can be properly supplied by `libstdc++` instead of the Qt libraries that seem to not have it?
