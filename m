From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/atd : remove non-deterministic test of batch command
Date: Fri, 23 Mar 2018 09:12:18 +0000
Message-ID: <37507.c375588726@nixpkgs.nixlore.dev>
In-Reply-To: <37507@nixpkgs.nixlore.dev>
References: <37507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37507#issuecomment-375588726
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never seen the `at` test fail. Relative timing looks reliable: `at now + 1min` is done before `sleep 1.5min`, no matter the system load. This test makes sense to me, no reason to change it.  
As for `batch`, waiting longer as you suggested may make the test pass in most cases - but then what is its significance? You cannot really test the desired "execute when system load is low" behavior unless you can reliably simulate high or low system load. No way to do that on Hydra.
