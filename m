From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Fix pam_kwallet5 integration
Date: Fri, 25 Aug 2017 13:37:34 +0000
Message-ID: <28470.c324922470@nixpkgs.nixlore.dev>
In-Reply-To: <28470@nixpkgs.nixlore.dev>
References: <28470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28470#issuecomment-324922470
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you describe in what way Qt assumes that libraries are in the first output, and why that assumption can't be fixed instead?

The last time I tried this was while `multiple-outputs` was still unmerged; the situation may have changed. Qt tends to remember paths used during the build by encoding them as strings in the library being built. Something about the first output causes it to always be remembered. If the first output is `bin`, and the libraries are in `out`, then there is a dependency cycle: binaries in `bin` have `out` in their `RPATH` and libraries in `out` have `bin` in their data sections because of some weird Qt thing. 

There are probably ways to mitigate this (`nukeReferences`?) but I am hesitant to do that because I never really understood what was going on. Or, maybe we can show this is no longer a problem.
