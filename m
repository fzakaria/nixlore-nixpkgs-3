From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce Elm closure
Date: Tue, 14 Jun 2016 16:50:39 +0000
Message-ID: <15800.c225944066@nixpkgs.nixlore.dev>
In-Reply-To: <15800@nixpkgs.nixlore.dev>
References: <15800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15800#issuecomment-225944066
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar, `enableSharedExecutables = false;` helps only for packages that have no library components. Once a package provides a library, it invariable depends on the transitive closure of its dependencies -- which includes GHC. If the libraries aren't neeed by end-users, then it might make sense to remove them to mitigate this problem.
