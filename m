From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsyslogd & syslog-nd: fix broken module
Date: Wed, 26 Sep 2018 13:34:00 +0000
Message-ID: <47306.rc220563382@nixpkgs.nixlore.dev>
In-Reply-To: <47306.rc220103362@nixpkgs.nixlore.dev>
References: <47306@nixpkgs.nixlore.dev> <47306.rc220103362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47306#discussion_r220563382
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rsyslogd.nix b/nixos/tests/rsyslogd.nix
> @@ -0,0 +1,27 @@
> [...]
> +      { services.rsyslogd.enable = true;
> +        services.journald.forwardToSyslog = false;
> +      };
> +
> +    machine2 =
> +      { config, pkgs, ... }:
> +      { services.rsyslogd.enable = true;
> +      };

Here is the test script I came up with:

```
{ system ? builtins.currentSystem }:

with import ../lib/testing.nix { inherit system; };
{
  test1 = makeTest {
    name = "rsyslogd-test1";
    meta.maintainers = [ lib.maintainers.aanderse ];

    machine =
      { config, pkgs, ... }:
      { services.rsyslogd.enable = true;
        services.journald.forwardToSyslog = false;
      };

    # ensure rsyslogd isn't receiving messages from journald if explicitly disabled
    testScript = ''
      $machine->waitForUnit("default.target");
      $machine->fail("test -f /var/log/messages");
    '';
  };

  test2 = makeTest {
    name = "rsyslogd-test2";
    meta.maintainers = [ lib.maintainers.aanderse ];

    machine =
      { config, pkgs, ... }:
      { services.rsyslogd.enable = true;
      };

    # ensure rsyslogd is receiving messages from journald
    testScript = ''
      $machine->waitForUnit("default.target");
      $machine->succeed("test -f /var/log/messages");
    '';
  };
}
```

When I run this `nix-build rsyslogd.nix -A test1` the result/ folder has no bin/ under it, so I cannot interactively run the test in a VM. Reviewing elk.nix was helpful, but I'm still not sure how I can interactively run the test as described in https://nixos.org/nixos/manual/index.html#sec-running-nixos-tests.
