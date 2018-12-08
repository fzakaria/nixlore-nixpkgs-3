From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Sat, 08 Dec 2018 17:35:15 +0000
Message-ID: <51733.rc240011236@nixpkgs.nixlore.dev>
In-Reply-To: <51733.rc240010340@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.rc240010340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r240011236
X-GitHub-Login: Mic92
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

The contribution checklist looks doable as it is mostly how to format patches: https://sourceware.org/glibc/wiki/Contribution%20checklist

I can also submit a patch, but I would need a proper explanation of the change as required here: https://sourceware.org/glibc/wiki/Contribution%20checklist#Detailed_Explanation_of_the_Patch
