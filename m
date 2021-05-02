From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sun, 02 May 2021 08:59:50 +0000
Message-ID: <85039.c830775358@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-830775358
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok,  i've moved all the tests that don't work to [a separate branch](https://github.com/evils/nixpkgs/tree/rasdaemon-tests)
(latest there is an attempt to use machine.send_monitor_command("pcie_aer_inject_error") that fails
and a failure to install error-inject.edac-inject into the VM environment (seems to work fine in a pure shell)
help welcome :)

this PR is now just rasdaemon, a module for it, error-injection tools to test the module on bare metal,
and vm-tools as a byproduct that may be useful to run mce-test on one's own (i can't package that...)

the occasional failure of the test seemed to be due to copying the ExecStartPost from the source's example service
this appears to be resolved by removing the line

the module now has a testing option to set up the kernel with required config and modules for error injection
and an extraModules option with `i7core_edac` as an example, which is hopefully a reasonable breadcrumb for users like

@luflosi
mind trying this out?
