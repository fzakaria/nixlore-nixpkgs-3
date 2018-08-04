From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s is from bootstrap tools??
Date: Sat, 04 Aug 2018 10:31:12 +0000
Message-ID: <36947.c410440215@nixpkgs.nixlore.dev>
In-Reply-To: <36947@nixpkgs.nixlore.dev>
References: <36947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36947#issuecomment-410440215
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a solution for this based on https://github.com/NixOS/nixpkgs/pull/36948, but the hairy problem is that a number of packages that used to find `libgcc_s.so` from Glibc and would need to be modified to find it from the new location. I don't quite want to debug this in time to be in 18.09, so I guess we can just upgrade the bootstrap tools in the meantime.
