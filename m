From: "steshaw" <steshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3.1 -> 9.4.0
Date: Wed, 24 Jul 2019 06:54:55 +0000
Message-ID: <65294.c514505311@nixpkgs.nixlore.dev>
In-Reply-To: <65294@nixpkgs.nixlore.dev>
References: <65294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65294#issuecomment-514505311
X-GitHub-Login: steshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Early in the review, we changed `pythonPath` to `propagatedBuildInputs`. I just noticed that [in the previous commit](https://github.com/steshaw/nixpkgs/commit/361e9185c83166b44419e05e75fc8473875df6ea#diff-484d6b0899e99c0337042427750ecf75), this change was reversed because a of bad interaction with `python3`...

It builds either way for me. Just not sure how to check if I'm breaking `python3`.
