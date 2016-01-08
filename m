From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: principial linking problems when putting static and dynamic libraries into different directories
Date: Fri, 08 Jan 2016 15:17:53 +0000
Message-ID: <12085.c170029039@nixpkgs.nixlore.dev>
In-Reply-To: <12085@nixpkgs.nixlore.dev>
References: <12085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12085#issuecomment-170029039
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, linker scripts do allow to have a file containing `INPUT(/path/to/something/to/link)`, but they don't solve this problem, unfortunately. When I do this with gcc, the linker leaves path to the _script_ in RPATH which fails on any run attempt (or ldd). Apparently this won't work for stuff found by `-lfoo`, only by adding files to be linked explicitly.

Now I'm thinking of patching `ld` to resolve symlinks, i.e. link against the canonized paths of libraries. Then that symlink approach should work. Also we could auto-symlink `$dev/lib/* -> $lib/lib/*` and thus avoid lots of errors, as not specifying the output would lead to extra retained runtime dependencies instead of errors.
