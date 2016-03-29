From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Tue, 29 Mar 2016 21:16:44 +0000
Message-ID: <10851.c203108930@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-203108930
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After fixing some static analysis reports, I had to change the override mechanism as mentioned above, and I also had to revisit the test cases to use `foldTree` (added as part of commit 9fe5a47) instead of the `fold` function, because this was causing a stack overflow (~15k packages to compare).
