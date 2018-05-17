From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xsslock: add module
Date: Thu, 17 May 2018 22:59:21 +0000
Message-ID: <40619.rc189125088@nixpkgs.nixlore.dev>
In-Reply-To: <40619.patch.47a1fabc648c@nixpkgs.nixlore.dev>
References: <40619@nixpkgs.nixlore.dev> <40619.patch.47a1fabc648c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40619#discussion_r189125088
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xss-lock.nix b/nixos/tests/xss-lock.nix
> @@ -0,0 +1,26 @@
> [...]
> +  testScript = ''
> +    $machine->start;
> +    $machine->waitForX;
> +    $machine->waitForUnit("xss-lock.service", "alice");
> +
> +    $machine->fail("pgrep xlock");
> +    $machine->systemctl("suspend");
> +    $machine->sendKeys("a"); # wakeup

Suspending the VM is quite fragile and non-deterministic. This test only works if the VM does _not_ go fully into suspend yet by the time the keypress event arrives. Try `sleep 5` in the perl script (not the VM) after the `systemctl("suspend")` :  once the VM is really suspended, it doesn't come back, and the test is stuck.

As an alternative, try to activate xsslock using DPMS: `$machine->succeed("xset dpms force standby");` instead of suspend and sendKeys. This will also activate the screen locker and should give you a reliable test.
