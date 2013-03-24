From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-5.16.2: configure fails
Date: Sun, 24 Mar 2013 11:45:40 +0000
Message-ID: <386.c15355143@nixpkgs.nixlore.dev>
In-Reply-To: <386@nixpkgs.nixlore.dev>
References: <386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386#issuecomment-15355143
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really proper solution can only work by **disabling** access to unwanted paths. On NixOS we don't have /usr, when building as root one can switch to nix using chroot builds. For the other cases, I know only the dirty way through LD_PRELOADing some sandboxing libc wrapper (which we don't have AFAIK).
