From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve release-cross tests
Date: Thu, 29 Dec 2016 18:39:59 +0000
Message-ID: <21414.c269673526@nixpkgs.nixlore.dev>
In-Reply-To: <21414@nixpkgs.nixlore.dev>
References: <21414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21414#issuecomment-269673526
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those assertions should be failing, so I figured Hydra would have no idea whether there is a derivation behind them. Maybe it has some magic, but in any event I don't want the job to dissapear if the assert isn't thrown. I'll try something like `if .... then "passing-job" runCommand {} "touch $out" else runCommand "failing-job" {} "false"`
