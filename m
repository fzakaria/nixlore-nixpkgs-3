From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Sun, 08 Mar 2020 20:23:18 +0000
Message-ID: <82051.c596248203@nixpkgs.nixlore.dev>
In-Reply-To: <82051@nixpkgs.nixlore.dev>
References: <82051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82051#issuecomment-596248203
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea about reasons for the style... so your `hashedMirrors` style might even be preferable AFAIK.  (Assuming it's also never garbage-collected, right?)  When I was (involved in) updating the tarballs because of the last glibc bump, I just discovered how the URL was composed and kept to the style.

**If** we were to follow the style currently used for x86_64, I believe the URLs would be:
```
http://tarballs.nixos.org/stdenv-linux/armv5tel/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/busybox
http://tarballs.nixos.org/stdenv-linux/armv5tel/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/bootstrap-tools.tar.xz
http://tarballs.nixos.org/stdenv-linux/armv6el/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/busybox
http://tarballs.nixos.org/stdenv-linux/armv6el/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/bootstrap-tools.tar.xz
http://tarballs.nixos.org/stdenv-linux/armv7el/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/busybox
http://tarballs.nixos.org/stdenv-linux/armv7el/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/bootstrap-tools.tar.xz
```

_I'm not sure why we typically use http://tarballs.nixos.org. I'd expect http**s**:// to be preferable nowadays, but I don't feel strongly about this case._
