From: "burke" <burke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using bundlerEnv with the gem kubeclient fails with a NameError
Date: Thu, 26 Mar 2020 18:59:02 +0000
Message-ID: <83442.c604623481@nixpkgs.nixlore.dev>
In-Reply-To: <83442@nixpkgs.nixlore.dev>
References: <83442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83442#issuecomment-604623481
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, we work around this by requiring [nix_store_safeguard.rb](https://gist.github.com/burke/ac6b653d6abe62b1d2be34c557d41b6e) with `RUBYOPT`, but the solution is... suboptimal. I wonder if there's some alternative strategy that doesn't involve symlinking code (but also doesn't wastefully copy it all).
