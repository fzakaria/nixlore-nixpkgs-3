From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] wxGTK: use GTK 3 by default
Date: Sun, 10 Nov 2019 14:24:18 +0000
Message-ID: <73145.c552199364@nixpkgs.nixlore.dev>
In-Reply-To: <73145@nixpkgs.nixlore.dev>
References: <73145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73145#issuecomment-552199364
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've addressed some of the failures [here](https://github.com/Evils-Devils/nixpkgs/tree/wxwidgets-gtk3)
i set `withGtk2 = true;` where it seemed appropriate (where the source doesn't mention gtk3),
though maybe using wxGTK29 is more appropriate for those?

i also defaulted wxGTK31 to gtk3, nothing was negatively affected.

i'm still seeing these failures
- dolphinEmu; @delroth seems involved in that, perhaps they can offer clarification?
- prusa-slicer; wxWidgets not found
- slade, sladeUnstable; should support gtk3 but can't find it
- wxsqliteplus; is not fixed by setting `withGtk2 = true;`

and these which are also broken without this PR
- electricsheep
- pcsx2
- salut_a_toi
- sasview
