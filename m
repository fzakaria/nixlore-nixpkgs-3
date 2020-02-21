From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-timeout: disable flaky test
Date: Fri, 21 Feb 2020 12:33:28 +0000
Message-ID: <80718.r362598350@nixpkgs.nixlore.dev>
In-Reply-To: <80718@nixpkgs.nixlore.dev>
References: <80718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80718#pullrequestreview-362598350
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `test_fix_setup_func_only`, `test_fix_finalizer_func_only`, `test_ini_timeout_func_only` and `test_timeout_marker_inheritance` are also flaky (yes, that's a lot, but as I have said, "it's kinda the entire point of the module to make tests flaky").

However, I will admit that `test_suppresses_timeout_when_pdb_is_entered` is most likely to cause issues as it's doing the most processing (which can cause the scheduler to schedule away), increasing the probability of flakiness being discovered. IMO all of those tests should be disabled, but disabling `test_suppresses_timeout_when_pdb_is_entered` is a big improvement still.
