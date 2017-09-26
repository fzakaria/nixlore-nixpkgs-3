From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sct: fix segfault when DISPLAY is empty, clean up derivation
Date: Tue, 26 Sep 2017 14:01:37 +0000
Message-ID: <29801.rc141065238@nixpkgs.nixlore.dev>
In-Reply-To: <29801.rc141062716@nixpkgs.nixlore.dev>
References: <29801@nixpkgs.nixlore.dev> <29801.rc141062716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29801#discussion_r141065238
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sct/default.nix b/pkgs/tools/X11/sct/default.nix
> @@ -1,31 +1,26 @@
> [...]
>      sha256 = "01f3ndx3s6d2qh2xmbpmhd4962dyh8yp95l87xwrs4plqdz6knhd";
> -    
> -    # Discussion regarding the checksum and the source code can be found in issue #17163 
> -    # The code seems unmaintained, yet an unknown (probably small change) in the code caused 
> -    # failed builds as the checksum had changed.
> -    # The checksum is updated for now, however, this is unpractical and potentially unsafe 
> -    # so any future changes might warrant a fork of the (feature complete) project. 
> -    # The code is under public domain.

There are several problems with this comment:

* `The code is in public domain` is now in metadata.
* The change that has been made is not unknown and basically incorporates `patchPhase` that I've also removed.
* Digest change is not potentially unsafe, that's misleading. It can only result in failed builds.

Also I'd argue that it's overly verbose. Keep in mind that `sct.c` hasn't been updated for a year and a half and probably never will be. The discussion (#17163) is mentioned in 62ba6b07f23dc4149d754aa92fed9d9e844c77fd and is easily retrievable in case if needed.
