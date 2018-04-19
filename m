From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Thu, 19 Apr 2018 17:36:21 +0000
Message-ID: <38991.c382819683@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-382819683
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I interpreted your "Change master to set only LOCALE_ARCHIVE_2_27" as removing plain `LOCAL_ARCHIVE`. If you keep both then the first example:

````
nixos/modules/installer/tools/nixos-enter.sh:LOCALE_ARCHIVE=$system/sw/lib/locale/locale-archive chroot "$mountPoint" "$system/activate" >&2 || true
````
doesn't work because now there will be both `LOCALE_ARCHIVE_2_27` and `LOCALE_ARCHIVE` in the environment and the former takes precedence so the plain `LOCALE_ARCHIVE` is effectively ignored.
