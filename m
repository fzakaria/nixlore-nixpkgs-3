From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: earlyoom service: Cannot configure second part of -m/-s parameters
Date: Sat, 28 Mar 2020 01:18:20 +0000
Message-ID: <83504.c605373785@nixpkgs.nixlore.dev>
In-Reply-To: <83504@nixpkgs.nixlore.dev>
References: <83504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83504#issuecomment-605373785
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ljli I also liked the old behaviour much better, but I think it would be extra confusing to deviate from upstream's defaults.

Would you be up to implementing

>  The new flag behavior could be covered with new options `freeMemThreshold{SigKill,SigTerm}` respective `freeSwapThreshold{SigKill,SigTerm}` that would be mutually exclusive with `freeMemThreshold` respective `freeSwapThreshold`.

? And then we would add extra documentation to highlight

> both memory and swap must be below minimum for earlyoom to act.

and point out what you have to set to get the old behaviour back.
