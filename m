From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: COSMIC - Wallpaper page in `cosmic-settings` is black
Date: Thu, 17 Dec 2026 09:35:32 +0000
Message-ID: <508831.c7801627931@nixpkgs.nixlore.dev>
In-Reply-To: <508831@nixpkgs.nixlore.dev>
References: <508831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508831#issuecomment-7801627931
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cosmic module sets `environment.pathsToLink = ["/share/backgrounds"];` and I guess some perl script creates the folders both in the system profile and the user profiles even though the user profile doesn't have any packages with files in `share/backgrounds`. Might be easiest to ask cosmic whether they can check whether the dir is empty or to support multiple backgrounds folders.
