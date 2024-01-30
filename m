From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.libX11 - runtime dependency on xorg.libXcursor?
Date: Tue, 30 Jan 2024 07:51:06 +0000
Message-ID: <24137.c1916255744@nixpkgs.nixlore.dev>
In-Reply-To: <24137@nixpkgs.nixlore.dev>
References: <24137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24137#issuecomment-1916255744
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One idea I had would be to build the packages each on their own (as is done currently) but then copy them together into a single "libX11" and adjust their rpaths via patchelf.
