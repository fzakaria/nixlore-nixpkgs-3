From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Sun, 26 Jan 2020 14:23:25 +0000
Message-ID: <78501.r348382542@nixpkgs.nixlore.dev>
In-Reply-To: <78501@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#pullrequestreview-348382542
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a good idea.

Since this is a breaking change to the output hash, can you rename the `verifyCargoDeps` variable to something else like `archiveCargoDeps`? That way external users will get an explicit break rather than mysteriously changing hashes.

Since fetchcargo now produces two entirely different outputs, what do you think of creating a new `fetchCargoTarball` fetcher instead? There would be a bit of duplication but it would also avoid having that logic inter-linked.
