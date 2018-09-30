From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Boost fiber fix #47537
Date: Sun, 30 Sep 2018 21:19:02 +0000
Message-ID: <47540.c425752904@nixpkgs.nixlore.dev>
In-Reply-To: <47540@nixpkgs.nixlore.dev>
References: <47540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47540#issuecomment-425752904
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for spotting this bug. However, a first analysis (see https://github.com/NixOS/nixpkgs/issues/47537#issuecomment-425752654) indicates that the header file is broken during the build process, which may be a result of a more general bug.

So instead of fixing the symptom in `postFixup` like you do here, let's find and fix the underlying issue causing it.  A purely symptomatic fix should only be a last resort.

I advise against merging this unless we really understand the cause of the problem.
