From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SHA hash incorrect for ghcjs-boot
Date: Wed, 04 Feb 2015 17:50:25 +0000
Message-ID: <6143.c72902912@nixpkgs.nixlore.dev>
In-Reply-To: <6143@nixpkgs.nixlore.dev>
References: <6143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6143#issuecomment-72902912
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We talked about this a bit at compose conf this weekend. I think it's due to one or more files inside the repo differing only in case, so when you clone it onto Mac OS (default case-insensitive filesystem), those files overlap and you get a different output hash. Here's one of them that we found: https://github.com/basvandijk/case-insensitive/issues/17#issuecomment-72467114
