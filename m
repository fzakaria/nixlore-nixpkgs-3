From: "elianora" <elianora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.evdi: Build fails due to missing drm_fb_helper.h
Date: Tue, 29 Dec 2026 10:21:30 +0000
Message-ID: <606937.c8182272329@nixpkgs.nixlore.dev>
In-Reply-To: <606937@nixpkgs.nixlore.dev>
References: <606937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606937#issuecomment-8182272329
X-GitHub-Login: elianora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229102130.8Ctmkt2vgdeRd_1pzzzFkLtrmnmJC4V1JlFYqUpabK8@z>

> [@elianora](https://github.com/elianora) So, will updating evdi package in Nixpkgs also work ?

If updated to the latest version in nixpkgs, it should work, yes. The issue is simply that there is not a tag or release that includes 7.4 support in the EVDI repository, so you'd have to pick a commit on main. 

I'm unsure how fully tested those changes are yet as I'm unfamiliar with how the EVDI repository manages things, but I can confirm that at least as of [commit bd30781170116687cc6bc8615231dc8a9ab74205](https://github.com/DisplayLink/evdi/tree/bd30781170116687cc6bc8615231dc8a9ab74205) that things seem to be working.

EDIT: Also of note, I believe the `conftest.sh` patch currently used by nixpkgs to no longer be necessary with this updated version.
