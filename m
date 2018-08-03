From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Fri, 03 Aug 2018 14:55:42 +0000
Message-ID: <44183.c410279237@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-410279237
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had this issue with my Radeon Pro WX 2100. Reverting `mesa_drivers` to version 18.0.5 solved the no-display problem for me, but now my display is almost unusably slow, with extensive tearing and artifacts.

I have some graphics issue with one or another of my machines *every* time there is a major version bump of Mesa. We should consider being more conservative about upgrading Mesa, and keeping older versions of the drivers in Nixpkgs longer.
