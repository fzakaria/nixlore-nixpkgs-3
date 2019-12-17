From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.numpy: consistent mklSupport attribute
Date: Tue, 17 Dec 2019 18:16:54 +0000
Message-ID: <74894.c566684490@nixpkgs.nixlore.dev>
In-Reply-To: <74894@nixpkgs.nixlore.dev>
References: <74894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74894#issuecomment-566684490
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could another option be some sort of compute-optimized stdenv? The hope is that then we can just assume LAPACK/BLAS are consistent for anything compute-related. GPUs would probably need another stdenv that wraps a cpu-only stdenv. Folks can then overlay with the compute environment of their choice and we can centralize the various hacks used to add nvidia support.
