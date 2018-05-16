From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape fails on nixpkgs-unstable
Date: Wed, 16 May 2018 20:05:30 +0000
Message-ID: <40586.c389648305@nixpkgs.nixlore.dev>
In-Reply-To: <40586@nixpkgs.nixlore.dev>
References: <40586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40586#issuecomment-389648305
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a Make issue. We used to have CMake with Inkscape but then changed it to fix #39175. Hopefully we can switch back once #40046 is fixed.

Something to try is setting ```enableParallelBuilding = false;```
