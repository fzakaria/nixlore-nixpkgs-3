From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Itk: 5.0.1 -> 5.1.0
Date: Tue, 28 Apr 2020 17:18:20 +0000
Message-ID: <86142.c620742566@nixpkgs.nixlore.dev>
In-Reply-To: <86142@nixpkgs.nixlore.dev>
References: <86142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86142#issuecomment-620742566
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp -- h5cc and h5c++ are compiler wrappers so most likely they would be used by other derivations, although it's a bit unseemly to have them fail at runtime.  Not sure what the best solution is here -- these are somewhat incidental programs built by the ITKHDF5 module which aren't needed to compile most programs using ITK (including all reverse deps in the Nixpkgs tree such as ANTs).  Is it worth it to create a wrapper for them?
