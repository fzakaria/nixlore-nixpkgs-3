From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Mon, 29 Apr 2019 11:44:04 +0000
Message-ID: <56265.c487548077@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-487548077
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse  The reason it worked for you: `nixos-install` (when not called with `--no-bootloader`) and the QEMU VM builders both call `switch-to-configuration` which in turn runs `systemd-tmpfiles`.

After a cursory look, it seems to me that the current use of `systemd.tmpfiles` is compatible with setting up the tmpfiles just before `basic.target`. If this is indeed correct, we can add `before` to `systemd-tmpfiles-setup.service` and add a note to the option docs that the tmpfiles are only available after `basic.target`.

**Edit:** Delete suggestion to remove the tmpfiles setup from `switch-to-configuration`. Reason: `switch-to-configuration` calls `systemd-tmpfiles` without the `--boot` parameter, which is present in the tmpfiles service. Still, it's problematic to retain the tmpfiles setup, because it's not called in all NixOS install scenarios. This could lead to compatibility issues when tmpfiles are used before `basic.target`.
