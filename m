From: "VShell" <VShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re-organise firefox
Date: Fri, 01 Jan 2016 17:40:40 +0000
Message-ID: <12065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12065
X-GitHub-Login: VShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox, at present, comes in five different packages:
- firefox
- firefox-wrapper
- firefox-bin
- firefox-esr
- firefox-esr-wrapper

The issue is that that firefox package is inevitably not what the user wants, causing issues when they try to enable plugins or configure pulseaudio.

I suggest reorganising Firefox into the following package attributes:
- firefox (current firefox-wrapper, with name "firefox")
- firefox-unwrapped (current firefox, with name "firefox-no-plugins")
- firefox-esr (current firefox-esr-wrapper, with name "firefox-esr")
- firefox-esr-unwrapped (current firefox-esr, with name "firefox-esr-no-plugins")
- firefox-bin

This would match better with what users expect, both through `nix-env -i` and `config.systemPackages`, but would also break backwards compatibility for people who currently have the wrapperless Firefox installed. What do people think?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12065
