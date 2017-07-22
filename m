From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading spotify to 1.0.59 causes segfault
Date: Sat, 22 Jul 2017 12:22:59 +0000
Message-ID: <27560.c317180203@nixpkgs.nixlore.dev>
In-Reply-To: <27560@nixpkgs.nixlore.dev>
References: <27560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27560#issuecomment-317180203
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs discovered that the segfault appears to originate in libcef.so which is included with spotify.

    [335928.835048] traps: .spotify-wrappe[25323] general protection ip:7f850a9b0ce4 sp:7ffe47f12a60 error:0
    [335928.835052]  in libcef.so[7f850924a000+6e67000]
    [335928.838998] .spotify-wrappe[25291]: segfault at 0 ip 00000000005f5d07 sp 00007ffc948d5ff8 error 6 in .spotify-wrapped[400000+23e8000]
