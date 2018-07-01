From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Sun, 01 Jul 2018 20:42:25 +0000
Message-ID: <41894.c401631859@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#issuecomment-401631859
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildbot-pkg` needs to be excluded from these bulk updates unless you are going to update the rest of buildbot. Updating `buildbot-pkg` implicitly updates all the buildbot plugins, causing them to have hash mismatches. #38483 caused this same breakage before.
