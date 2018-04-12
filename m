From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: 2.2.2 -> 2.3.2
Date: Thu, 12 Apr 2018 09:33:10 +0000
Message-ID: <36437.c380740136@nixpkgs.nixlore.dev>
In-Reply-To: <36437@nixpkgs.nixlore.dev>
References: <36437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36437#issuecomment-380740136
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what its worth, arch and debian both disable it in their packages. Gentoo has this

```
local simd_opt="--disable-avx"
if( (use cpu_flags_x86_avx) || (use cpu_flags_x86_avx2) || (use cpu_flags_x86_sse4_1) ); then
	simd_opt="--enable-simd"
fi
```
`--enable-simd` used to be the way to set that option, until somebody upstream complained that its not fine-grained enough and they replaced it with all those other options :/
