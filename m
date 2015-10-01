From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-cargo-deps: sh -> bash
Date: Thu, 01 Oct 2015 21:50:37 +0000
Message-ID: <10123.c144859961@nixpkgs.nixlore.dev>
In-Reply-To: <10123@nixpkgs.nixlore.dev>
References: <10123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10123#issuecomment-144859961
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does require recalculation of depsSha256 - it will appear to work for packages which have already been fetched in the past, but any re-fetch will result in a different value. Once I've figured out what to do re: @dezgeg 's point I'll recompute them and add to the PR.
