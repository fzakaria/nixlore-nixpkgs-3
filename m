From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do you generate libreoffice sources?
Date: Fri, 16 Sep 2016 04:51:37 +0000
Message-ID: <18649.c247517790@nixpkgs.nixlore.dev>
In-Reply-To: <18649@nixpkgs.nixlore.dev>
References: <18649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18649#issuecomment-247517790
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't figure out how to run [`generate-libreoffice-srcs.sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/libreoffice/generate-libreoffice-srcs.sh).

You get the source package, you unpack download.lst from the source
package, you pass the full path to download.lst as the only parameter to
the script, you redirect the output of the script to a .nix file.

> This is some very... advanced... bash for me, and I'm not making much progress trying to read the code. Should we consider rewriting this is something that might be easier to read?

Given that most such rewrites end up being rewrites into Perl, the 
result will not be necessarily easier to read.

download.lst doesn't have fully consistent format, so the code parsing
it doesn't really have an option of being straightforward…
