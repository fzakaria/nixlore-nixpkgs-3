From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Thu, 26 Nov 2015 12:07:18 +0000
Message-ID: <7701.c159897341@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-159897341
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `_moveToOutput` wasn't originally intended as being part of the "public interface", but it seems handy, so I agree it should be renamed.
- `propagatedOutputs`: the current design is an analogy of what distros do &ndash; they have libfoo-dev with headers that also depends on `libfoo` containing the so-libs ([concrete example](https://packages.debian.org/stretch/libglib2.0-dev)). As an alternative, I think it would be possible to create symlinks $dev/lib/\* -> $out/lib/\* (or ld-scripts), also solving some string references like `${libfoo}/lib`, but it would result into collisions in environments containing both `libfoo.dev` and `libfoo.out` (and maybe some other consequences I haven't thought of).
- `outputInclude` got there... just because autotools always allow to specify that path. It isn't really used yet and maybe it will never be. We could remove it, but it would IMHO only be a very minor simplification.
- `.out`: I call it the main output, and typically I put libraries in there instead of creating `.lib`, especially in packages where libraries are the main thing. The reason is that "all the remaining files" go into `.out` because still `--prefix=$out`, and the libraries often do reference some of those files, e.g. locale or some other data.
