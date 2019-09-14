From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitlab: Fix state directory permissions, clean up initializers directory
Date: Sat, 14 Sep 2019 12:08:11 +0000
Message-ID: <68721.c531474530@nixpkgs.nixlore.dev>
In-Reply-To: <68721@nixpkgs.nixlore.dev>
References: <68721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68721#issuecomment-531474530
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you restored the `tmpfiles` rules from prior to these changes but set `tmpfiles` mode to `z` for the individual files owned by `root` that would save a recursive `chown` + `chmod`, allow you to run the script unprivileged, and not require any further changes at a later time, I believe.
