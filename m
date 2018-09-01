From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Sat, 01 Sep 2018 15:51:50 +0000
Message-ID: <45345.c417868481@nixpkgs.nixlore.dev>
In-Reply-To: <45345@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#issuecomment-417868481
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr Need a bit of help.

I am working on pulling the tests for the cloned config into installer.nix. I am able to use the `extraConfig` option to pull in the required `nesting.clone` options. I have defined an `extraTestCommands` through which I want to inject the test commands for the clone option into `testScriptFunc`.  Here is where I have run into issues with the string escaping of Nix.  I have pushed my changes to the below branch. 

Could you please take look at the below branch and comment ? I was hoping to execute `${extraTestCommands}` as one executes `${preBootCommands}` currently.

https://github.com/vmandela/nixpkgs/blob/grub-child-config-debug/nixos/tests/installer.nix#L331

~~~
 clone-test-extracommands = { extraTestCommands =
        ''
        # And just to be sure, check that the machine still boots after
        # "nixos-rebuild switch".
        $machine = createMachine({ ''${hdFlags} qemuFlags => "''${qemuFlags}", "boot-after-rebuild-switch" });
        ''${preBootCommands}
        $machine->waitForUnit("network.target");
        $machine->shutdown;
        '';
};
~~~
