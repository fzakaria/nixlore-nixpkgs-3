From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: principial linking problems when putting static and dynamic libraries into different directories
Date: Sat, 02 Jan 2016 11:54:30 +0000
Message-ID: <12085.c168384015@nixpkgs.nixlore.dev>
In-Reply-To: <12085@nixpkgs.nixlore.dev>
References: <12085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12085#issuecomment-168384015
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would work, but it would link against paths that contain both *.a and *.so, which would defeat the purpose of splitting the outputs. Link scripts might be usable instead of symlinks; maybe that will be the easiest way in the end.

There's also libtool which explicitly requires both *.a and *.so be in the same directory, so it seems a good idea to approach it from that side.
