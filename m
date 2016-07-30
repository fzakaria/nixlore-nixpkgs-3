From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Illegal Instruction: 4 on macOS 10.12 Sierra
Date: Sat, 30 Jul 2016 21:05:54 +0000
Message-ID: <17372.c236389926@nixpkgs.nixlore.dev>
In-Reply-To: <17372@nixpkgs.nixlore.dev>
References: <17372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17372#issuecomment-236389926
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure that error arises from `dyld` moaning about something in your Mach-O. Any chance you could try setting a few of [these variables](https://developer.apple.com/library/mac/technotes/tn2124/_index.html#//apple_ref/doc/uid/DTS10003391-CH1-SECDYLD) to ask `dyld` to tell you what it's up to and see if it shows you what might be wrong?
