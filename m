From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Fri, 18 Dec 2015 07:47:06 +0000
Message-ID: <11798.c165705219@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-165705219
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were multiple impure references in cc-wrapper scripts. I wonder if it's better to hardcode the paths directly 093f58b2c8c4854886acb694081ce90d1e1b2045 or just specify `PATH='@coreutils@/bin'` at the beginning of a script. (IIRC that shouldn't affect `$PATH` value _exported_ by the script, but I'm not certain.)
