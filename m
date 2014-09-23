From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: Use xcrun to determine the DEPLOYMENT_TARGET
Date: Tue, 23 Sep 2014 17:03:44 +0000
Message-ID: <4235.c56553862@nixpkgs.nixlore.dev>
In-Reply-To: <4235@nixpkgs.nixlore.dev>
References: <4235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4235#issuecomment-56553862
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, but the whole point of setting MACOSX_DEPLOYMENT_TARGET is to make the builds more predictable, which we would lose here. In that case it's easier to just not set MACOSX_DEPLOYMENT_TARGET.

Is it only `10.6` that no longer works? Would a higher value like `10.7` work?
