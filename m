From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Mon, 24 Mar 2014 16:50:26 +0000
Message-ID: <2020.c38469122@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38469122
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those instruction will probably give a messy system as there is no way to update the environment on upgrades (nixos-rebuild switch) apart from logging out and back in again. Not doing this will lead to newly started applications trying to use the old version of freetype. To make matters worse: this old version can be garbage collected (as there is a new version available and the current (but not yet activated) environment points to that). So the workaround is a no-no for me. 

But if there is indeed a legal issue I will turn to building stuff locally. 
Although I'm pretty sure pure software patents aren't really valid in most non-US countries.
