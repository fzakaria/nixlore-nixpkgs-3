From: "a-h" <a-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Benchmark NixOS configurations against CIS guidelines
Date: Sun, 13 Oct 2024 16:23:36 +0000
Message-ID: <11790.c2409039447@nixpkgs.nixlore.dev>
In-Reply-To: <11790@nixpkgs.nixlore.dev>
References: <11790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11790#issuecomment-2409039447
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The https://github.com/aquasecurity/linux-bench tool can assess distros for their CIS conformance.

Out of the box, my basic NixOS 24.05 configuration scored:

```
71 checks PASS
173 checks FAIL
109 checks WARN
```

Using https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/hardened.nix, the results came in at:

```
83 checks PASS
161 checks FAIL
109 checks WARN
```

With a little tuning, I could knock a few more off the list, e.g.:

```nix
  boot.kernel.sysctl = {
    # CIS 3.2.9.a - Disable IPv6 Router Advertisements
    "net.ipv6.conf.all.accept_ra" = 0;
    "net.ipv6.conf.default.accept_ra" = 0;
  };
```

However, the tests in the program don't always pick up the correct results.

In this example, explicitly setting `Protocol 2` is picked up, but `MaxAuthTries` of 4 isn't. That's probably a bug in the `linux-bench` tool, which can likely easily be fixed.

```nix
  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
    # CIS 5.2.4 - Ensure SSH Protocol is set to 2
    # CIS 5.2 SSH Server Configuration
    extraConfig = ''
      Protocol 2
      MaxAuthTries 4
      PermitEmptyPasswords no
      PermitUserEnvironment no
      MaxSessions 4
      LoginGraceTime 60
    '';
  };
```

Test `1.1.1.1.a Ensure mounting of cramfs filesystems is disabled` fails, despite the hardened module explicitly blocking the kernel module: https://github.com/NixOS/nixpkgs/blob/132098649f8cf513cc35eaa17cd5f414284f0516/nixos/modules/profiles/hardened.nix#L66

In this case, the test probably needs to be reworked to support NixOS.

To get NixOS to CIS benchmarks, I think the way forward would be to create a new repo, e.g. `github.com/nix-community/cis` or similar.

* The repo would contain a flake that creates a virtual machine disk image based on the hardened profile, along with customisations to pass CIS benchmark tests.
* The repo would also contain a Nix function that validates NixOS configuration for CIS, e.g. checks that `services.xinetd.enable` is false (`2.1.10 Ensure xinetd service is not enabled`). The idea being to check a NixOS configuration for errors at build time, not runtime.
* The VM would include the `linux-bench` tool by packing it up, and including it in the disk image.
* The repo would have a CI/CD process that builds the VM, runs the linux-bench tool inside it, and collects the results (e.g. over SSH), failing CI if a regression is found - i.e. a test stops working.

We'd then need to:

* Set up a project in Github. Create epics for each area: [ `1.1 Filesystem Configuration`, `1.2 Configure Software Updates` etc. ]
* Add an issue for each item, e.g. `1.2.1 Ensure package manager repositories are configured`.
* Each issue can be closed by one of the following:
  - An explanation of why the test is not valid in NixOS - e.g. NixOS doesn't use the FHS, so the underlying issue can't happen on NixOS.
  - A merged PR to the flake.nix or configuration.nix that makes the `linux-bench` tool pass.
  - An update to the version of the `linux-bench` tool, because the underlying tool was updated to support NixOS - assuming that aquasecurity are up for PRs to their tool. If they're not up for it, then we create a NixOS specific version.
  - An update to the NixOS configuration validator function that ensures the benchmark passes.
  - Optionally, an explanation of why you might not include the configuration that makes this test pass. For example, `1.1.4 Set noexec option for /tmp Partition` means that the system cannot build software (probably what you want for a secure system, but not always, e.g. for build servers).

This would allow us to:

- Track progress on all CIS benchmark items through to completion.
- Provide an audit trail of work done, and to have traceability from CIS requirement through to specific configuration options.
- Automate the process of checking configurations using the `linux-bench` tool.
- Automate checking of new versions of NixOS, by having another VM image.
- Present the repo as evidence to independent security auditors who can check over the work and raise issues.
