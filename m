From: "NotHr" <NotHr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zasper: init at 2.3.1
Date: Wed, 16 Dec 2026 17:12:43 +0000
Message-ID: <598685.c7779246903@nixpkgs.nixlore.dev>
In-Reply-To: <598685@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#issuecomment-7779246903
X-GitHub-Login: NotHr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216171243.pQ0jSy1uOWlw004bmTQUZiPbfkGDmPppZO1MMUdxXkY@z>

for subPackages tried removing it, build failed in tests because agents tests need git and launcher test needs ps. it also installed the fakeagent test helper. so removed subPackages, added git + procps to nativeCheckInputs and excluded fakeagent with excludedPackages. now all tests run, earlier only root pkg tests were running. thanks for pointing it out
