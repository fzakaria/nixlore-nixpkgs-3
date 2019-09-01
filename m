From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/module/deluge: fix directory ownership.
Date: Sun, 01 Sep 2019 10:41:05 +0000
Message-ID: <67852.c526907241@nixpkgs.nixlore.dev>
In-Reply-To: <67852@nixpkgs.nixlore.dev>
References: <67852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67852#issuecomment-526907241
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Yes, I suspected that :) The issue is that it does not work for me and the appropriate test in the repo fails on master. I am happy to get it fixed with using `tmpfiles.d`, but my patience ran out when trying to figure out what is going wrong in the systemd land.

@aanderse It is a bit messy, hard to get to get it shared. But the issue is reproducible with `nix-build nixos/tests/deluge.nix`. This PR fixes this test to pass.

I am happy to get hints how to fix it with `tmpfiles.d` mechanisms and update the PR.
