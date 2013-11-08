From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Fri, 08 Nov 2013 11:21:21 +0000
Message-ID: <1187.c28056150@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-28056150
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti There should be no noticeable negative impact for systems that don't use grsecurity. 

As for Firefox and Chromium, paxctl is only ran when nixpkgs.config.grsecurity is true. If it's false (the default) we don't modify the binaries. 

As for the qimageblitz patch, it's just declaring that the stack does not contain executable code. On non-grsecurity systems, it should behave the same in terms of performance and functionality, except you may have better protection against exploits on programs that use this library if your CPU supports the NX bit (as most x64 CPUs do).
