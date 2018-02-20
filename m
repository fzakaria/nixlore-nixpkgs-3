From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bioconductor: 3.4 -> 3.6
Date: Tue, 20 Feb 2018 23:01:43 +0000
Message-ID: <35023.c367151678@nixpkgs.nixlore.dev>
In-Reply-To: <35023@nixpkgs.nixlore.dev>
References: <35023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35023#issuecomment-367151678
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like GenomicRanges had a version bump since I made the original pull request. Turns out old packages are not available at the url we use for bioc packages, which makes bioc quite fragile.  I've addressed this by adding the archive url to the list of urls searched for packages, which should help prevent breakage whenever a bioc package is update. I've also re-updated all the packages that have changed since my original pull request.
