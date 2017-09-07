From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enable cgroup accounting
Date: Thu, 07 Sep 2017 21:25:12 +0000
Message-ID: <29095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29095
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to see systemd services in netdata monitoring. For that "cgroup accounting" is needed.

https://github.com/firehol/netdata/wiki/monitoring-systemd-services

The question is if enabling it on all systems would have any negative effect. In that case i would activate it only when netdata service is enabled.

Arch Linux, Ubuntu and Fedora seem to have it enabled by default. debian not.

### Steps to reproduce

`systemd-cgtop` shows no resources for services.

## Technical details
* System: NixOS 17.03.1700.51a83266d1 (Gorilla)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "17.03.1700.51a83266d1"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29095
