From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] [WIP] Windows Subsystem for Linux
Date: Thu, 13 Jun 2019 01:19:55 +0000
Message-ID: <63049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63049
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# backstory

See https://github.com/NixOS/nixpkgs/issues/30391

# technical information

WSL2 is different to WSL1, see https://docs.microsoft.com/en-us/windows/wsl/wsl2-install for specifics but overall does not change how operating system distributions should package, register and ship their distribution into the app store. 

See below for reference implementations for WSL1 which also work for WSL2:
- https://github.com/microsoft/WSL-DistroLauncher 
- https://salsa.debian.org/rhaist-guest/WSL/blob/master/create-targz.sh
- https://wslstorestorage.blob.core.windows.net/wslblob/Ubuntu.1604.2017.711.0_v1.appx
- https://github.com/Microsoft/WSL/issues/2618
- https://github.com/DDoSolitary/LxRunOffline/releases
- https://github.com/Microsoft/WSL/blob/master/CONTRIBUTING.md#8-detailed-logs

# contacts at microsoft

There's certain discussions I'll be able to have with Microsoft that others won't (NDA info stuffs) but for everything else these two folks are our contacts:

- https://twitter.com/benhillis (software engineer)
- https://twitter.com/craigaloewen (program management)


# next steps
- [x] Registered an account for the NixOS Foundation in the MSFT app store and reserve "NixOS" as an app name. 
- [ ] Identify people to help out (comment on this PR and I'll grant you push access)
- [ ] WSL does not support systemd without https://github.com/arkane-systems/genie so we need to check it out.
- [ ] Create expression that generates an installation of nixos (without grub, containermode?) that produces a `install.tar.gz`
- [ ] Import `https://github.com/microsoft/WSL-DistroLauncher`, customize it and consume `install.tar.gz`.
- [ ] Iterate until it works on a Windows 10 machine
- [ ] Send the `appx` to Microsoft (speak with Geoff) for pre-check verification.
- [ ] How do we make this repeatable ala @GrahamcOfBorg? `WSL-DistroLauncher`  requires windows.
- [ ] Obtain appstore credentials from @edolstra 
- [ ] Automatic (or manual via shell script) uploading of the generated `appx` to the Windows Store

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63049
base-commit: eaac62106419a4275d1c333a961e93e58d23ce94
