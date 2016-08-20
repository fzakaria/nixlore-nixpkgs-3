From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dejadup init:34.2.
Date: Sat, 20 Aug 2016 14:19:49 +0000
Message-ID: <17844.c241202661@nixpkgs.nixlore.dev>
In-Reply-To: <17844@nixpkgs.nixlore.dev>
References: <17844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17844#issuecomment-241202661
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok. Like you said, all the libsecret package needed was a simple vala dependency. HOWEVER, the vala default package need to change to the recent vala over runtime bugs (related to the issues I talked about before that were sorted out in upstream).

Summary: For this package, https://github.com/NixOS/nixpkgs/pull/17867 should just compile and work. If you're seeing runtime issues, depend on vala_0_32 for now until it becomes the default.

(EDIT) Be sure to specify the major vala version you want (vala_0_32 most likely) instead of just vala. Apparently vala can break between major versions going both forwards and backwards :/
(EDIT2) Using vala_0_32 (or whichever version works here) is now mandatory (https://github.com/NixOS/nixpkgs/pull/17898) :D
