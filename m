From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: remove cross suffix from envHook
Date: Wed, 21 Nov 2018 18:49:16 +0000
Message-ID: <50881.c440772499@nixpkgs.nixlore.dev>
In-Reply-To: <50881@nixpkgs.nixlore.dev>
References: <50881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50881#issuecomment-440772499
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we could make a flow chart on this. But basically it comes down to:

- if it’s used as a library then it goes in buildInputs.
- if it’s used as a compiler then it goes in nativeBuildInputs to produce cross binaries. depsBuildBuild to produce native binaries.
- if it’s executed by the builder, then it goes in nativeBuildInputs.
- all setup hooks should go in nativeBuildInputs.
- if it’s an interpreter that will be needed by an installed script, it should go in buildInputs. otherwise it is probably only needed at build time and can go in nativeBuildInputs.

These are not mutually exclusive though. In some cases we will need more than one version of a software (native built vs. cross built).
