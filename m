From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slimserver: indexing doesn't work
Date: Wed, 16 May 2018 12:27:53 +0000
Message-ID: <40589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40589
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The slimserver service in NixOS 18.03 doesn't complete the indexing of
media due to a missing dependency.

### Steps to reproduce
Enable slimserver by adding the following line to `configuration.nix`:

```nix
  services.slimserver.enable = true;
```

Then build & install this configuration. Then connect to the port 9000
using a browser and configure the service to scan a directory
containing some (audio) media files. In my installation the service
aborts the scan with the following lines dumped to the log visible by
running `journalctl -eu slimserver`:

```
[18-05-16 12:42:33.4502] main::main (331) Error: Failed when running main scan: [Can't locate Media/Scan.pm in @INC (you may need to install the Media::Scan module) ...
BEGIN failed--compilation aborted at /nix/store/wm3zzp1j3x248kaa0kr4a2rlraqd1bln-perl-slimserver-7.9.0/Slim/Utils/Scanner/LMS.pm line 18.
Compilation failed in require at /nix/store/wm3zzp1j3x248kaa0kr4a2rlraqd1bln-perl-slimserver-7.9.0/Slim/Media/MediaFolderScan.pm line 78.
]
[18-05-16 12:42:33.4506] main::main (332) Error: Skipping post-process & Not updating lastRescanTime!
        (in cleanup) Internal error: Root Logger not initialized. at /nix/store/wm3zzp1j3x248kaa0kr4a2rlraqd1bln-perl-slimserver-7.9.0/lib/perl5/site_perl/Log/Log4perl/Logger.pm line 580.
        (in cleanup) Internal error: Root Logger not initialized. at /nix/store/wm3zzp1j3x248kaa0kr4a2rlraqd1bln-perl-slimserver-7.9.0/lib/perl5/site_perl/Log/Log4perl/Logger.pm line 580
```

See also the discussion on the AUR package page at https://aur.archlinux.org/packages/logitechmediaserver/?comments=all

## Technical details

- system: `"x86_64-linux"`
- host os: `Linux 4.15.18, NixOS, 18.03.132336.ef74cafd3e5 (Impala)`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.0.1`
- channels(root): `"nixos-18.03.132336.ef74cafd3e5"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40589
