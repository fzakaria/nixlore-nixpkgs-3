From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos systemPackages: rework default outputs
Date: Thu, 28 Jan 2016 10:46:49 +0000
Message-ID: <12653.c176119657@nixpkgs.nixlore.dev>
In-Reply-To: <12653@nixpkgs.nixlore.dev>
References: <12653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12653#issuecomment-176119657
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, how we handle the outputs:
- For build inputs we take the default output (typically "dev") extended by propagating some others. That seems to work very well.
- For string references the default output is chosen. That's suboptimal, typically. The output should be always specified and we could do eval-time checks, but that would imply too much rewriting. In the meantime we might use `buildEnv` of some outputs, e.g. those that are propagated into build inputs by default.
- For `systemPackages`: minimalistic variant `pkg.bin or pkg.out or pkg` proposed in this PR.
- For `nix-env`: currently it looks at the `outputs` attribute and installs all those. (If it doesn't exist, it installs just what is passed.) We might better make it configurable in future, perhaps similarly to `systemPackages`. Note that consequently even `nix-env -iA pkg.out` will install all outputs. We might avoid this e.g. by removing `outputs` attribute from every output.
