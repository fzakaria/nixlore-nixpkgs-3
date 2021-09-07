From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage does not work with sandbox for projects with external dependencies
Date: Tue, 07 Sep 2021 21:22:45 +0000
Message-ID: <61760.c914638546@nixpkgs.nixlore.dev>
In-Reply-To: <61760@nixpkgs.nixlore.dev>
References: <61760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61760#issuecomment-914638546
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just came across this issue myself. Turns out that I forgot to update `fetchAttrs.sha256` in `buildBazelPackage`, so it was just using the outdated fetch'd libs from a previous build. Putting fake values in there and forcing a refetch does the trick 👍
