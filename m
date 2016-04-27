From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent module: run in foreground as upstream recommends
Date: Wed, 27 Apr 2016 02:04:55 +0000
Message-ID: <14994.c214944570@nixpkgs.nixlore.dev>
In-Reply-To: <14994@nixpkgs.nixlore.dev>
References: <14994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14994#issuecomment-214944570
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the quick feedback @edolstra. `ssh-agent` does not use `sd_notify` to signal readiness (which would change the type from "simple" to "notify").

This issue is similar to the thread on #14881 - the same arguments on that PR would apply here.

If we keep it `forking` shouldn't we review all the other services that are set to `simple` or blank to verify that the `forking` approach actually finishes initializing before forking and then changing them to `forking` instead?
