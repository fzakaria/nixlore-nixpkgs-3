From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Fri, 18 Dec 2015 15:08:07 +0000
Message-ID: <11798.c165799903@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-165799903
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `PATH` explicitly (and not including its previous value) at the top of our scripts is actually pretty appealing. Advantages (if we make it a policy):
- We don't accidentally inherit stuff from the user's shell
- We don't have to adorn every invocation of a utility with its full path
- We get a loud failure if we forget a dependency, because the utility won't be found
- We could in theory verify semi-automatically that our scripts follow the policy (by looking for `PATH=` in the first few lines, and ensuring that `PATH` isn't referenced on the RHS)

:+1: from me on that approach
