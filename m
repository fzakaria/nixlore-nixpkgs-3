From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Sun, 16 Jul 2017 21:33:14 +0000
Message-ID: <27344.c315638788@nixpkgs.nixlore.dev>
In-Reply-To: <27344@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#issuecomment-315638788
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extremely insightful! I'll play around with git bisect today when I get the chance.

I just fixed the qa_qtgui failure. The error was `cannot connect to X server`, so I disabled that specific test on linux since it will ALWAYS fail in a NixOS build environment. (in ad60e6e)



And I might as well fix the style issues! I'll do it while I'm fixing the above.


nixpkgs.urh seems to be enabled on darwin now, but won't compile due to some QT59 build error. This is because urh sets platforms to ﻿platforms.unix and this PR enables darwin support for all of its inputs, so I might make urh explicitly linux-only for now.
Also might want to look at  https://github.com/NixOS/nixpkgs/issues/22688 regarding PYTHONPATH
