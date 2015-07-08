From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Powertop doesn't work out of the box
Date: Wed, 08 Jul 2015 12:15:26 +0000
Message-ID: <5424.c119555482@nixpkgs.nixlore.dev>
In-Reply-To: <5424@nixpkgs.nixlore.dev>
References: <5424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5424#issuecomment-119555482
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Powertop actually tries to load the module - via `/sbin/modprobe msr`, which doesn't work because there's no `/sbin/` on NixOS. We just need to patch the path to `modprobe`, which https://github.com/NixOS/nixpkgs/pull/8702 does.
