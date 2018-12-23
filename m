From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix unprivileged sandbox build
Date: Sun, 23 Dec 2018 00:29:35 +0000
Message-ID: <52672.c449606052@nixpkgs.nixlore.dev>
In-Reply-To: <52672@nixpkgs.nixlore.dev>
References: <52672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52672#issuecomment-449606052
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very much in favor of enabling this sort of usage!! However for something as absolutely critical as coreutils, I'm reluctant to disable so many tests.  On one hand, AFAIK we've never had a problem with coreutils that a)was a build env/configuration problem and not just the fallout of intentional coreutils behavior change across version, AND/OR b)tests would have caught.  On the other hand, we really don't want avoidable problems in these tools.

* Disabling it (somehow?) only on such environments: similar (but less widespread) risks, and I expect would break hashes? Which is unfortunate, although I'm given the impression HPC users often require/prefer alternative NIX_STORE paths anyway.
* Can an appropriate sandbox be created for this? Execution in QEMU?

I'm not entirely against this if we can't find other solutions, but seems worth at least brainstorming other ways first :).
