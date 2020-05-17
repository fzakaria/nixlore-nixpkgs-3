From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/security/acme: Specify SyslogIdentifier= for systemd services
Date: Sun, 17 May 2020 22:46:03 +0000
Message-ID: <86797.c629872567@nixpkgs.nixlore.dev>
In-Reply-To: <86797@nixpkgs.nixlore.dev>
References: <86797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86797#issuecomment-629872567
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`makeJobScript` from `nixos/modules/system/boot/systemd.nix` explicitly says:
```
        # The derivation name is different from the script file name
        # to keep the script file name short to avoid cluttering logs.
```

The script file names are short:
`/nix/store/msci5xyl3lpsajdli80swrhpy5ivwwn8-unit-script-prepare-kexec-start/bin/prepare-kexec-start`

`systemd.exec(5)` says about `SyslogIdentifier=`:
```
       SyslogIdentifier=
           Sets the process name ("syslog tag") to prefix log lines sent to the logging system or the kernel log
           buffer with. If not set, defaults to the process name of the executed process. This option is only
           useful when StandardOutput= or StandardError= are set to journal or kmsg (or to the same settings in
           combination with +console) and only applies to log messages written to stdout or stderr.
```

It seems systemd for some reason the whole binary name is picked for `SyslogIdentified=`, not `prepare-kexec-start`. If we could get this to work, we wouldn't need to manually fixup each module…
