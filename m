From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld-wrapper incurs 10 second overhead per link for large projects
Date: Tue, 25 Jul 2017 13:15:08 +0000
Message-ID: <27609.c317733441@nixpkgs.nixlore.dev>
In-Reply-To: <27609@nixpkgs.nixlore.dev>
References: <27609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27609#issuecomment-317733441
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I think you've found/eliminated roughly half of the quadratic behaviour:

Overhead now decreased from 10 to 4 seconds per executable.

(Note this is still a big deal, because the actual `ld.gold` execution takes ~a couple milliseconds, so for my 10 executables it makes the difference between waiting half minute and instantaneous~ ~1 second.)
