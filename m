From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.python35Packages.jupyter collides with itself (or its dependencies)
Date: Sat, 04 Mar 2017 07:21:56 +0000
Message-ID: <23466.c284134065@nixpkgs.nixlore.dev>
In-Reply-To: <23466@nixpkgs.nixlore.dev>
References: <23466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23466#issuecomment-284134065
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting.

`jupyter` is a metapackage depending on several packages. It doesn't do anything really. When you import from `jupyter` it forwards the call to `jupyter_core`.

I've added a priority so that it now uses the file from `jupyter_core` by default. The fix is in master, release-16.09 and release-17.03 so you should have it in your channel shortly.
