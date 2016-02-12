From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use File::Spec to remove double backslashes from grub conf file
Date: Fri, 12 Feb 2016 17:00:12 +0000
Message-ID: <12956.c183413129@nixpkgs.nixlore.dev>
In-Reply-To: <12956@nixpkgs.nixlore.dev>
References: <12956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12956#issuecomment-183413129
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is some documentation on File::Spec->canonpath from the [documentation](http://perldoc.perl.org/File/Spec.html):

> canonpath
> No physical check on the filesystem, but a logical cleanup of a path.
>    $cpath = File::Spec->canonpath( $path ) ;
> Note that this does _not_ collapse x/../y sections into y. This is by design. If /foo on your system is a >symlink to /bar/baz, then /foo/../quux is actually /bar/quux, not /quux as a naive ../-removal would give >you. If you want to do this kind of processing, you probably want Cwd 's realpath() function to actually >traverse the filesystem cleaning up paths like this.
