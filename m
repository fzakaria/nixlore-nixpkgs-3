From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Don't fail on haskell configure warning
Date: Sat, 15 Dec 2018 18:13:54 +0000
Message-ID: <51971.r185362577@nixpkgs.nixlore.dev>
In-Reply-To: <51971@nixpkgs.nixlore.dev>
References: <51971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51971#pullrequestreview-185362577
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am sorry, but this modification has very bad consequences for our ability to detect broken configurations in Nixpkgs. I cannot in good consciousness merge this PR.

What we could do is to make the consistency check configurable, i.e. we could add an argument to the generic builder, like `allowInconsistentDependencies`, that disables the configure-time check for that particular build, but defaults to false for everyone who doesn't set it otherwise explicitly.

Removing that check unconditionally is not an option.
