From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-journald: fix CVE-2018-16864 and CVE-2018-16865
Date: Thu, 10 Jan 2019 13:31:14 +0000
Message-ID: <53755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53755
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Recently, [3 vulnerabilities have been discovered in systemd-journald](https://www.qualys.com/2019/01/09/system-down/system-down.txt), 2 of them being memory corruptions and 1 being an information leak/ buffer overflow.
While the 3rd vulnerability has already (accidentally) been fixed in systemd 235 (NixOS 18.09 uses 239), the 2 memory corruptions remain an issue.

[Patches for systemd master are available here](https://github.com/systemd/systemd/pull/11374).

These are the Debian security tracker bugs for reference: [CVE-2018-16865](https://security-tracker.debian.org/tracker/CVE-2018-16865), [CVE-2018-16864](https://security-tracker.debian.org/tracker/CVE-2018-16864)

On a longer term scale we should think about enabling more security mechanisms in NixOS, as these vulnerabilities could've been made unexploitable by the `-fstack-clash-protection` gcc flag, as done in openSUSE and Fedora.
See [this discourse thread](https://discourse.nixos.org/t/userland-hardening-with-gcc-fstack-clash-protection/1854) or #53753 for further discussion.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53755
