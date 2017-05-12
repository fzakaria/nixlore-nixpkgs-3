From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.6 -> 0.9.7
Date: Fri, 12 May 2017 15:05:14 +0000
Message-ID: <25738.c301102020@nixpkgs.nixlore.dev>
In-Reply-To: <25738@nixpkgs.nixlore.dev>
References: <25738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25738#issuecomment-301102020
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lsix updated patching and version.

@copumpkin There is still the issue with buildbot daemon mode not working, which appears to be due to PYTHONPATH.  I'm not entirely sure how to fix this, but it started happening with https://github.com/NixOS/nixpkgs/commit/ca5a1d927f13c4c36e2112c68b3512eda5f76e0c and/or https://github.com/NixOS/nixpkgs/commit/49b20e5569c584f2f2db6475ab6ab63ee7d62116

this is the error:
`/nix/store/6lyqi13na3l72b7x66sdgc3bl814niwl-wrapped-buildbot-0.9.7/bin/buildbot start /tmp/002
Following twistd.log until startup finished..
The buildmaster took more than 10 seconds to start, so we were unable to confirm
that it started correctly. Please 'tail twistd.log' and look for a line that
says 'BuildMaster is running' to verify correct startup.
`
