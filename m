From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add high-dpi module
Date: Wed, 13 May 2020 17:27:48 +0000
Message-ID: <87730.c628135460@nixpkgs.nixlore.dev>
In-Reply-To: <87730@nixpkgs.nixlore.dev>
References: <87730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87730#issuecomment-628135460
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't found a good way to enable HiDPI *without* setting the `-dpi` flag (in SDDM+Plasma5). I don't understand why xserver can't detect my DPI from the EDID, I thought it was an Nvidia quirk, but perhaps it's intentional to preserve the 96 dpi. Xorg.log reports `Max Image Size [cm]: horiz.: 34  vert.: 19` on Dell XPS 9570 with Nvidia proprietary driver.

That said, I think we should have a clear warning in the description that this is a collection of hacks, and not really an ideal way to set DPI. In addition to the issues @emilazy describes, I think this messes up external monitors. At least it will use 196 dpi regardless of individual DPIs.
