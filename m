From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.12.0 -> 0.13.0
Date: Tue, 15 May 2018 00:58:18 +0000
Message-ID: <40424.c389008622@nixpkgs.nixlore.dev>
In-Reply-To: <40424@nixpkgs.nixlore.dev>
References: <40424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40424#issuecomment-389008622
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I submit that these are interesting changes but ought to be considered in a separate PR.

Yeah absolutely, since there is a smaller change possible to upgrade the version that's what we should do first.

> Ultimately, as a rule author, I don't want to have to write rules in one way when in Nixpkgs (which I can't detect reliably) and another elsewhere.

I see, that makes sense. I was interested in using Nix under macOS, so it's a very different situation: if Bazel works exactly like installed with brew, as in refers to the shell path either as defined in the calling environment or as defined as bash default, and uses a lot of binaries from there, then it's very hard to achieve reproducible builds when using it.

---

Will close this PR and create a new one for darwin support once the upgrade has been merged on its own in #40205 or #40525.
