From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: parallel xz
Date: Tue, 14 Apr 2020 12:16:13 +0000
Message-ID: <85214.c613408134@nixpkgs.nixlore.dev>
In-Reply-To: <85214@nixpkgs.nixlore.dev>
References: <85214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85214#issuecomment-613408134
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder about the practical effects.  `man xz`:
> Threaded  decompression  hasn't been implemented yet.  It will only work on files that contain multiple blocks with size information in  block  headers.   All  files  compressed  in  multi-threaded  mode meet this condition, but files compressed in single-threaded mode don't even if --block-size=size is used.
