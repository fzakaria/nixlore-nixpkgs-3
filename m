From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system.autoUpgrade: optionally allow rebooting the system on kernel change
Date: Wed, 03 Jul 2019 22:06:22 +0000
Message-ID: <64267.c508270771@nixpkgs.nixlore.dev>
In-Reply-To: <64267@nixpkgs.nixlore.dev>
References: <64267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64267#issuecomment-508270771
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option has a description, so it should show up.
Default is false for allowReboot, so it should yield the same result as the current version, unless the allowReboot is enabled.
I don't think there's any test that can actually test an upgrade. I've ran it on nixos-19.03 channel and it does what it's supposed to, i.e. build the new generation, check if the kernel has changed. If the kernel is the same, it runs a switch. If the kernel has changed, it will boot into the new generation.
