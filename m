From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Random test failures in nixos.tests.boot.biosUsb
Date: Sat, 23 Apr 2022 12:27:29 +0000
Message-ID: <15690.c1107463578@nixpkgs.nixlore.dev>
In-Reply-To: <15690@nixpkgs.nixlore.dev>
References: <15690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15690#issuecomment-1107463578
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukegb I tried implementing what you suggested:

```nix
        testScript =
          ''
            ${optionalString (extraConfig ? usb) ''
            import subprocess
            subprocess.run("${pkgs.vmtouch}/bin/vmtouch -lfvd -m 1G ${extraConfig.usb}", shell=True, check=True)
            ''}
            machine = create_machine(${machineConfig})
            ...
```

But that fails because vmtouch can't lock that much memory. Is there a way to raise the ulimits for a test?
