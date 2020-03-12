From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.6.1 -> 3.6.3
Date: Thu, 12 Mar 2020 16:17:10 +0000
Message-ID: <82377.c598277271@nixpkgs.nixlore.dev>
In-Reply-To: <82377@nixpkgs.nixlore.dev>
References: <82377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82377#issuecomment-598277271
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, and for flagging potential issues!

Sounds like "mainline" GTK should work now, although it also sounds like libsass is one of those libraries that's hard to update without breaking stuff :/. https://github.com/sass/libsass/issues/3033 is the upstream bug discussing memory consumption issues, currently without resolution other than "stop doing the sass pattern that triggers the bug".

Based on this, it sounds like 3.6.1 or 3.6.2 with a CVE patch is the way to go now, because the alternative is to risk breaking a lot of builds right before 20.03 (which also needs this CVE patch).

I will try to build a 1.6.1+patches tonight. If that works, I'll update this PR to that.
