From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using nerd-fonts to patch arbitrary fonts
Date: Sat, 22 May 2021 14:12:16 +0000
Message-ID: <44329.c846414022@nixpkgs.nixlore.dev>
In-Reply-To: <44329@nixpkgs.nixlore.dev>
References: <44329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44329#issuecomment-846414022
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of a function I propose to have it be an option in the package instead, I think that would be easier to implement. This would look something like `nerdfonts.override { patchFonts = [ iosevka.override { privateBuildPlan = { ... }; } ]; }`. I'll try to make a prototype of this

EDIT: Here is a link to the drafted PR https://github.com/NixOS/nixpkgs/pull/124042
