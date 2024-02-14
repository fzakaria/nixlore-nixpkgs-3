From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate-config.pl does not work well with boot.kernelPatches.extraConfig
Date: Wed, 14 Feb 2024 04:41:32 +0000
Message-ID: <59914.c1943072449@nixpkgs.nixlore.dev>
In-Reply-To: <59914@nixpkgs.nixlore.dev>
References: <59914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59914#issuecomment-1943072449
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I understand what's going on here. I had this issue and fixed it by changing some `=lib.kernel.yes` options to `=lib.kernel.module`. The problem was that a prerequisite option was set to module, and so answering `y` is invalid. You can see what option is having causing problems (one at a time) by scrolling up to the first message before all the `Error in reading or end of file.`s

You can see this in the original problem:

`USB Mass Storage support, NAME: USB_STORAGE, ALTS: M/n/?, ANSWER: y`

`M/n/?` are the possible options, module, no, or `?` (help). But then generate-config gave it `ANSWER: y` and then everything breaks
