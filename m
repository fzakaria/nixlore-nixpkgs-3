From: "binaryphile" <binaryphile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Datadog: package update + module refactoring
Date: Fri, 18 Aug 2017 13:29:35 +0000
Message-ID: <26350.c323353784@nixpkgs.nixlore.dev>
In-Reply-To: <26350@nixpkgs.nixlore.dev>
References: <26350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26350#issuecomment-323353784
X-GitHub-Login: binaryphile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing which is broken with the current package of dd-agent is the "Processes Memory Usage" report.  I've found that it depends on the [gohai](https://github.com/DataDog/gohai) package, which for some reason datadog decided not to include in their source-based installation process.

gohai is a binary which simply needs to be on the path, so it could be a propagatedBuildInput, if there were a nix gohai package.

I haven't tried creating one, so I don't know the difficulty level, but I thought I would share my findings.
