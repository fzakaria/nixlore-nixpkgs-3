From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disable tcp_wrappers where possible
Date: Tue, 31 Jan 2017 10:22:37 +0000
Message-ID: <22312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22312
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While working on https://github.com/NixOS/nixpkgs/pull/22303 I noticed that we still have tcp_wrappers support compiled for nfs-utils. Same goes for several other services:

* atftp
* tftp-hpa
* argus-clients
* argus
* sshl

tcp_wrappers feels to me a faulty way to impose security as we already have kernel-space iptables which should be more resilient and also much more configurable. I would be happy to go forward and remove its support where possible to promote NixOS firewall but first I want feedback as my opinion may be with flaws. For the record, Arch Linux [removed it some time ago](https://www.archlinux.org/news/dropping-tcp_wrappers-support/) but it's not exactly known as security-conscious distro.

If we progress with removing tcp_wrappers, it would also be a good idea to note this in NixOS manual because most NFS setup guides describe `/etc/hosts.{allow,deny}` as the way to secure NFS servers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22312
