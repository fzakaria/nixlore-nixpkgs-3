From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages attempt to run `make check` while cross compiling
Date: Mon, 08 Jan 2018 14:19:11 +0000
Message-ID: <30437.c355978535@nixpkgs.nixlore.dev>
In-Reply-To: <30437@nixpkgs.nixlore.dev>
References: <30437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30437#issuecomment-355978535
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should make stdenv ignore `doCheck` if cross-compiling (or only in those cases where a different HW is needed).  And probably use `crossAttrs` or something if you _really_ want to run checks even in that case.
