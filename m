From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changelog for 14.12 release
Date: Tue, 09 Dec 2014 09:41:42 +0000
Message-ID: <5263.c66256840@nixpkgs.nixlore.dev>
In-Reply-To: <5263@nixpkgs.nixlore.dev>
References: <5263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5263#issuecomment-66256840
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(possibly) user-visible and/or backwards-incompatible changes for VirtualBox:
- `imports = [ <nixpkgs/nixos/modules/programs/virtualbox.nix> ]` is no longer necessary, use `services.virtualboxHost.enable = true` instead (14f09e01c15591c10bf9a31e4f4b7987b5c6a71b).
- `services.virtualbox.enable` is now called `services.virtualboxGuest.enable` (444987193e47aad56f7e78684a11f8ded3b830a5).
- Hardening is now enabled by default (3e49487c1a3289acdb72c15e7a6d6105070dd420).

(possibly) user-visible and/or backwards-incompatible changes for Chromium:
- `enablePepperPDF` no longer necessary for PDF support (7eb4d3a3a9c65ec18eb1f5c8ad5872359ad51887), it's enabled by default.
- `chromium*Wrapper` packages no longer exist, because upstream removed NSAPI support (58bc1ef3d854f47d91d800d9bcfb9a0bee6bbcf1).
- `chromium-stable` is now `chromium` (31189616e430603e5ebf987c1f86f854f744627b).
