From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: Fix the xsession parameters
Date: Fri, 28 Apr 2017 16:02:11 +0000
Message-ID: <25138.c298037982@nixpkgs.nixlore.dev>
In-Reply-To: <25138@nixpkgs.nixlore.dev>
References: <25138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25138#issuecomment-298037982
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may work for you because you are using a desktop manager rather then a window manager.

It actually doesn't but looking at the specification I hoped it would. I expected that `$1` would contain "DM + WM" but the specifications unfortunately doesn't say if the double quotes actually escape the spaces... :o This actually fixes `lightdm` but breaks `slim` and `sddm`. The current situation seems to be horribly broken -> I'll update this PR and change " + " to "+" (no spaces). This should fix everything for `sddm` and `lightdm` but will most likely break `slim` (I'll add a workaround if it doesn't work).
