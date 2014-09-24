From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Replace resumeDevice with autodetection of hibernation partition
Date: Wed, 24 Sep 2014 01:42:31 +0000
Message-ID: <4244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4244
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new implementation automagically finds resume partition from all enabled swap partitions. It, therefore, workarounds Linux kernel's problem of having no way to find out which of all enabled swap partitions or devices was used as a resume one. It doesn't cover a case when user has a swap file because we can't specify resume offset not from the kernel command line; user should use boot.kernelParams for that for now.

This covers all old use cases of resumeDevice, because a resumeDevice should be in swapDevices by definition, and extends it by providing out-of-the-box hibernate support and supporting multiple swap devices; so I've removed old configuration option.

Tested on my machine with one swap partition; would be good to have a test with multiple partitions, but I can't see what can go wrong.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4244
base-commit: 39d93963808c60da0403402a55edb32e83621bcb
