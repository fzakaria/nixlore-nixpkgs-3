From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `azure-agent` needs to be updated to 2.2.x
Date: Thu, 26 Apr 2018 23:36:43 +0000
Message-ID: <39582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39582
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`azure-agent` packages `walinuxagent` (legacy/binary name `waagent`): https://github.com/Azure/WALinuxAgent

It currently packages `waagent-2.0`. The currently supported versions are 2.2.x.

I need some advice. Previously `waagent` was a single executable python script, so packaging was relatively straight-forward.

I'd like to package the latest v2.2.25, which looks like more of a typical python package?

https://github.com/Azure/WALinuxAgent/tree/v2.2.25

But I tried wrapping it as a typical pythonPackage and instead it started executing the actual agent service (this may be due to how their repo/project is setup though... I do not know much about pythong packaging.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39582
