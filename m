From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swap: extend randomEncryption to plainOpen and ability to select cipher
Date: Sat, 08 Jul 2017 09:42:40 +0000
Message-ID: <25999.c313845839@nixpkgs.nixlore.dev>
In-Reply-To: <25999@nixpkgs.nixlore.dev>
References: <25999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25999#issuecomment-313845839
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Data loss in this case is not a real problem because this applies only to swap. Worst case if it does not work is that the swap device is not fully setup and therefore you have no swap.

Another problem that could come into consideration: unexperienced users could make their swap encryption less secure than the default without noticing. But to be honest I think unexperienced users will only set `enable = true` and leave the other options to their default values.
