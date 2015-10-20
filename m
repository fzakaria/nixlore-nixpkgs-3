From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-runtime: build using new Runtime build system
Date: Tue, 20 Oct 2015 23:00:38 +0000
Message-ID: <10498.c149726229@nixpkgs.nixlore.dev>
In-Reply-To: <10498@nixpkgs.nixlore.dev>
References: <10498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10498#issuecomment-149726229
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main (potential, I'm not sure!) problem that I see is that Runtime includes NVIDIA's CG toolkit, which is under unfree license. If I understand correctly though, the license allows us to redistribute the libraries (i.e. build on Hydra), but that depends on Hydra's policy which I can't remember exactly.

Either way, I've removed `hydraPlatforms = []` statement -- let's see if it would build!
