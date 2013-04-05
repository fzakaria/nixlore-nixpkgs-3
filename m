From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teeworlds segfaults
Date: Fri, 05 Apr 2013 19:55:23 +0000
Message-ID: <447.c15977149@nixpkgs.nixlore.dev>
In-Reply-To: <447@nixpkgs.nixlore.dev>
References: <447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447#issuecomment-15977149
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, -g flag is there by default, but you have to set `dontStrip = true;` for the package that you want to retain address-to-symbol resolution. Then "gdb teeworlds" and then ":run", I think.
