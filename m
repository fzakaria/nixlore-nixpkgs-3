From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Sat, 08 Dec 2018 17:10:40 +0000
Message-ID: <51733.rc240010548@nixpkgs.nixlore.dev>
In-Reply-To: <51733.rc240010340@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.rc240010340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r240010548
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

It's possible. I don't know if it's actually legal to put dynstr in a different segment, and I doubt a compiler would do it. Also, they have like a 10 page contribution checklist, but yes it should be tried.
