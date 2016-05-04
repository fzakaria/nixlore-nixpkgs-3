From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.stack seems to have incorrect runtime dependencies
Date: Wed, 04 May 2016 15:22:45 +0000
Message-ID: <15216.c216900294@nixpkgs.nixlore.dev>
In-Reply-To: <15216@nixpkgs.nixlore.dev>
References: <15216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15216#issuecomment-216900294
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

d74d8161bf452fd8c3eee259aed832998d6be841 creates a top-level attribute "stack" that contains only the executable -- not the library. That gives a closure size of ~17 MB. I'll merge that patch to `master` shortly.
