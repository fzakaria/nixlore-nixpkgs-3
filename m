From: "takilazy" <takilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mdatp
Date: Thu, 24 Dec 2026 14:58:34 +0000
Message-ID: <348654.c8037054926@nixpkgs.nixlore.dev>
In-Reply-To: <348654@nixpkgs.nixlore.dev>
References: <348654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348654#issuecomment-8037054926
X-GitHub-Login: takilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone still looking for a way to run Microsoft Defender for Endpoint on NixOS, I've put together an experimental Nix package and NixOS module:

https://github.com/takilazy/mdatp-nix

I've successfully tested it on both a NixOS VM and a physical AMD ThinkPad running NixOS 26.11 with COSMIC.

Currently verified:

- Device onboarding and licensing
- eBPF-based EDR
- Process, network and file telemetry in Advanced Hunting
- Passive mode
- Security intelligence updates
- On-demand scanning and quarantine
- Device identity persistence across reboots
- Coexistence with Microsoft Intune

The integration is declarative, supports both traditional configuration.nix and flakes, and does not require an FHS container or distribution identity spoofing.

There is also an automated upstream updater that verifies Microsoft's GPG-signed repository metadata and package checksums before proposing updates.

The main limitation is real-time antivirus protection, which has not passed functional testing. The project is currently focused on EDR in passive mode.

This is an unofficial and experimental integration, not a Microsoft-supported deployment.

Feedback, testing and contributions are welcome!
