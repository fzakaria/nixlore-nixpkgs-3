From: "JenniferPadilla" <JenniferPadilla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate-config.pl does not work well with boot.kernelPatches.extraConfig
Date: Tue, 18 May 2021 00:49:07 +0000
Message-ID: <59914.c842739868@nixpkgs.nixlore.dev>
In-Reply-To: <59914@nixpkgs.nixlore.dev>
References: <59914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59914#issuecomment-842739868
X-GitHub-Login: JenniferPadilla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 I found that if you add kernel configuration items to an `extraConfig` key of any `boot.kernelPatches` member, just as if you'd add any old kernel config for your own purposes, then that's already sufficient to override the wrong guesses `generate-config.pl` makes. So just add `RTW88_8822BE` and `RTW88_8822CE` as appropriate.
