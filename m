From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix .desktop file name
Date: Mon, 06 Mar 2017 12:50:28 +0000
Message-ID: <23518.c284387494@nixpkgs.nixlore.dev>
In-Reply-To: <23518@nixpkgs.nixlore.dev>
References: <23518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23518#issuecomment-284387494
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And indeed the fix we need is at https://cgit.freedesktop.org/xdg/xdg-utils/commit/scripts/xdg-mime.in?id=9dac27a442b0e44b3f235798b77715e26169500f.
By the way, chromium has xdg_utils as build input, but it is not a runtime dependency. Either we need to patch chromium to use the provided xdg_utils, or we can just remove xdg_utils from the imput list. With the current build, chromium looks for xdg-settings in the environment.
