From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iperf: broken on darwin
Date: Wed, 19 Oct 2016 03:20:02 +0000
Message-ID: <19669.c254700280@nixpkgs.nixlore.dev>
In-Reply-To: <19669@nixpkgs.nixlore.dev>
References: <19669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19669#issuecomment-254700280
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit more detail on why I suggested what I did since I may well be misinterpreting something. On OS X 10.11.6

```
$ nm /usr/lib/libSystem.dylib | grep "_mach"
                 U __mach_fork_child
0000000000001b56 t _mach_init_old
00000000000022b0 D _mach_init_routine
```

And if, when building `iperf3`, I manually run the failing step with the addition of `-L/usr/lib -lSystem`, it links successfully.
