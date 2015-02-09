From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sbcl as installed cannot dynamically load libraries without modifying environment
Date: Mon, 09 Feb 2015 19:20:03 +0000
Message-ID: <6206.c73571433@nixpkgs.nixlore.dev>
In-Reply-To: <6206@nixpkgs.nixlore.dev>
References: <6206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6206#issuecomment-73571433
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't language-dependent. Even c programs can do on-demand loading via dlopen. Typically it's easiest to use absolute library paths, e.g. take "${pkgs.openssl}/lib/libopenssl.so" in a nix string and substitute it as the library to open.

(For the most common startup loading in ELF executables we use RPATH to find the needed libs.)
