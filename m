From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Sat, 08 Dec 2018 20:01:03 +0000
Message-ID: <51733.rc240014873@nixpkgs.nixlore.dev>
In-Reply-To: <51733.rc240010340@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.rc240010340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r240014873
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/ldconfig-patchelf.patch b/pkgs/development/libraries/glibc/ldconfig-patchelf.patch
> @@ -0,0 +1,67 @@
> [...]
> ++		  break;
> ++	  }
> ++    }
> ++  if (loadaddr == (ElfW(Addr)) -1)
> ++	  return 1;
> ++
> ++  dynamic_strings = (char *) (file_contents + dyn_entry->d_un.d_val - loadaddr);
> ++  check_ptr (dynamic_strings);

Alright, I've submitted a bug report: https://sourceware.org/bugzilla/show_bug.cgi?id=23964
and a patch to the mailing list, we'll see what happens.
