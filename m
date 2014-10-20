From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.tmpSize option to adjust tmpfs size at /tmp
Date: Mon, 20 Oct 2014 08:59:01 +0000
Message-ID: <4593.c59707877@nixpkgs.nixlore.dev>
In-Reply-To: <4593@nixpkgs.nixlore.dev>
References: <4593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4593#issuecomment-59707877
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One potential problem: this causes /tmp to be mounted fairly late in the boot process (after systemd has started). But the activation script run in stage 2 might write to it before it's mounted.

Do we need a systemd unit for this? Defining `fileSystems."/tmp"` should also work, right? (And then it can also be mounted in the initrd.)
