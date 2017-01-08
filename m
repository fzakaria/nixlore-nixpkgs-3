From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binaries are not stripped
Date: Sun, 08 Jan 2017 14:27:21 +0000
Message-ID: <21667.c271154335@nixpkgs.nixlore.dev>
In-Reply-To: <21667@nixpkgs.nixlore.dev>
References: <21667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21667#issuecomment-271154335
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue and #15339 are somewhat orthogonal. #15339 ensures that we strip every file without restriction. This issue proposes to change the way we strip the current files. They are both useful, and should even be merged together to avoid two mass rebuilds.

Yours is a concern of package size, and mine of closure size. Nix uses stripping to remove references to build inputs. From that point of view, stripping with `-S` is enough. AFAIK, that's the historical reason why binaries are stripped. The idea was to remove these unwanted references. Size was not really a concern. My observation on the other hand is that many "strippable" objects reside outside of the given paths `"lib lib32 lib64 libexec bin sbin"`. I just want to strip everything by default, and let packagers explicitly exclude files or directories if need be.

As long as you do not --strip-all the shared objects, all _should_ be fine. That being said, you will find most of the annoying packages on a server, not on a desktop.
