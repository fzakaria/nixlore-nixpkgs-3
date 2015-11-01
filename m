From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdb: Use mcpp as the preprocessor (fixes #9480)
Date: Sun, 01 Nov 2015 00:44:36 +0000
Message-ID: <9501.c152783757@nixpkgs.nixlore.dev>
In-Reply-To: <9501@nixpkgs.nixlore.dev>
References: <9501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9501#issuecomment-152783757
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cpp` itself isn't large (~800 kB) and it only needs libc for dynamic linking. However, it still retains references to other directories from gcc. Maybe it doesn't really need to call the executables in them, but the references would have to purged at least.
