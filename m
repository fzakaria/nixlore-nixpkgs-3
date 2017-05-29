From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs doc: version convention for pre-releases
Date: Mon, 29 May 2017 15:40:11 +0000
Message-ID: <26173.c304689145@nixpkgs.nixlore.dev>
In-Reply-To: <26173@nixpkgs.nixlore.dev>
References: <26173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26173#issuecomment-304689145
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds to me like this PR suggests that nixpkgs should make up release numbers for unreleased software. IMHO, that's wrong.

I suggest to use date version when upstream does not provide a version number and never will. (Yes, some do that.) If upstream do have releases, but you absolutely want to package something that upstream doesn't consider ready yet, then use a "git describe" like format. That provides a way to relate the newer version to the latest release in a way that none of the other formats do.

Adding "unstable" to the package name just means that now the package is disassociated from the original package. Why would we want that? I think the version number + optional lowPrio is enough and preferred.
