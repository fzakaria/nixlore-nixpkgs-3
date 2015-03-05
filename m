From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: fix hibernation
Date: Thu, 05 Mar 2015 15:27:08 +0000
Message-ID: <6675.c77383596@nixpkgs.nixlore.dev>
In-Reply-To: <6675@nixpkgs.nixlore.dev>
References: <6675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6675#issuecomment-77383596
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, the [kernel docs](https://www.kernel.org/doc/Documentation/power/swsusp.txt) seem sparse on this, saying just "echo into /sys/power/resume" but not saying what. I found someone claiming that this usage is discouraged and therefore deliberately undocumented https://lkml.org/lkml/2007/5/27/49.

I meant to say this PR still doesn't allow one to set `boot.resumeDevice = "8:3";`, but that's probably fine. I wonder if the real cause of that specific case #6617 could be somewhere else.
