From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel: enable intel_pstate
Date: Tue, 06 Jan 2015 00:14:57 +0000
Message-ID: <5594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5594
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables `intel_pstate` power governor which takes advantage of modern Intel CPU features if available. It cannot be built as module and switches itself on automatically if processor is supported. Arguably, in some cases users might see worse consumption with it (although in most major distros now it is enabled by default [1](https://askubuntu.com/questions/544266/why-are-missing-the-frequency-options-on-cpufreq-utils-indicator/544273#544273), [2](https://unix.stackexchange.com/questions/117770/how-to-get-ondemand-governor-on-fedora), [3](https://wiki.archlinux.org/index.php/CPU_frequency_scaling#CPU_frequency_driver)) -- we can make it disabled by default if we want, though personally I don't think we need.

P.S. somehow if I write `[1] [2] [3]` in a GitHub comment, [2](https://unix.stackexchange.com/questions/117770/how-to-get-ondemand-governor-on-fedora) is invisible -- is this a bug?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5594
base-commit: ebf4d5c62baaa9a78a42cb96746886e367c5158e
