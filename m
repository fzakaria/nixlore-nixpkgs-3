From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Meta refactor
Date: Mon, 30 Jan 2017 10:45:14 +0000
Message-ID: <22277.c276031037@nixpkgs.nixlore.dev>
In-Reply-To: <22277@nixpkgs.nixlore.dev>
References: <22277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22277#issuecomment-276031037
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: I left this as it was/is now, i.e. disallowed/broken packages are hidden but other packages that *depend* on such are shown.  Fixing that would be easy and I had it so originally, but there would be a large performance price for that query.

I used lib, as I originally thought it would be used by `buildEnv` and perhaps others as well, but later I realized that they use stdenv, too... so currently I know no other place that would utilize the functions. If you like, we can move the file to `pkgs/stdenv/generic/check-meta.nix` or similar and not expose the functions.
