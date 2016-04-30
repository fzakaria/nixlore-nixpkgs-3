From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver.displayManager: lightdm as default
Date: Sat, 30 Apr 2016 02:48:21 +0000
Message-ID: <12690.c215927297@nixpkgs.nixlore.dev>
In-Reply-To: <12690@nixpkgs.nixlore.dev>
References: <12690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12690#issuecomment-215927297
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like many said having a default display manager make little sense, we should automatically enable the display manager that fits the chosed desktop manager when no explicit choice is made.

Also after more experience with Nix, I tend to to think the `.enable = true` approach for options where multiple exclusive choices are available like `displayManager.something` is wrong.
It is treating related settings as totally unrelated and, in my opinion, a better approach would be to have a `displayManager.enabled` that type would be a sum type of all available display managers.
For reference, I use something similar for [input methods](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/i18n/input-method/default.nix).

For now I will just close this PR, thanks for all the comments!
