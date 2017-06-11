From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium won't start under hardened profile
Date: Sun, 11 Jun 2017 04:17:01 +0000
Message-ID: <26511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26511
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just switched to the [hardened profile][1], and Chromium now
fails to start, saying —

> [31931:31931:0611/032643.444522:FATAL:credentials.cc(137)] Check failed: error == EPERM || error == EUSERS || error == EINVAL || error == ENOSYS. : No space left on device

[A comment][2] in the hardened profile's definition says that "No
space left on device" is the error message generated if a program
tries to create a user namespace when user namespaces are, as under
the hardened profile, disabled via sysctl.

[Chromium documentation][3] says that Chromium does indeed use user
namespaces, as well as BPF, another thing that the hardened profile
disables or at least restricts.

I'm not sure Chromium not working is necessarily a bug, but I think it
at least worthy of a report.

[1]: <https://github.com/NixOS/nixpkgs/blob/73a1307a02bcd87c2d4df6ccd3d216373d2e59c3/nixos/modules/profiles/hardened.nix>
[2]: <https://github.com/NixOS/nixpkgs/blob/73a1307a02bcd87c2d4df6ccd3d216373d2e59c3/nixos/modules/profiles/hardened.nix#L60>
[3]: <https://chromium.googlesource.com/chromium/src/+/lkcr/docs/linux_sandboxing.md>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26511
