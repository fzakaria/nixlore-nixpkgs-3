From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grsecurity module: disable EFI runtime services by default
Date: Mon, 01 Aug 2016 14:31:21 +0000
Message-ID: <17425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17425
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling EFI runtime services creates a RWX mapping to kernel land, providing a venue for injecting malicious code into the kernel.

When grsecurity is enabled, we close this by default by disabling access to EFI runtime services, with an optional toggle to enable it if the user really needs it for some reason.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17425
base-commit: 402a53736eab190dc08ea8c350568f0b16b8c9f8
