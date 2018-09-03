From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Various build fixes
Date: Mon, 03 Sep 2018 18:46:01 +0000
Message-ID: <45967.c418176100@nixpkgs.nixlore.dev>
In-Reply-To: <45967@nixpkgs.nixlore.dev>
References: <45967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45967#issuecomment-418176100
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I should probably restrict the platforms on the ones that failed on darwin right?

Well, that depends on whether they built before. 

- `imgcat` built on darwin before this PR, so you can't just disable it: https://hydra.nixos.org/jobset/nixpkgs/trunk/jobs-tab?filter=imgcat.
- `sayonara` never built on darwin in available hydra history: https://hydra.nixos.org/job/nixpkgs/trunk/sayonara.x86_64-darwin/all
- same for `photoflow`.

So: please enable imgcat on darwin again, and we'll look at the logs in more detail (I can't open the ofborg logs above).
