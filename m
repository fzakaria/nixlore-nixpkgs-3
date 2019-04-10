From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fish shell displays ? instead of Powerline symbols
Date: Wed, 10 Apr 2019 09:32:48 +0000
Message-ID: <54418.c481616456@nixpkgs.nixlore.dev>
In-Reply-To: <54418@nixpkgs.nixlore.dev>
References: <54418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54418#issuecomment-481616456
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I'm a goof. It is `glibc` failing to find the locale archives, although I'm not exactly sure where it's going wrong. And current versions of `fish` _do_ tell you about what locale info they're getting from `glibc`, but at `--debug-level 5`:
```
? ~ ? fish --debug-level 5 -c exit ^| grep setlocale
<5> fish: init_locale() setlocale(): '(null)'
```
This means there are at least three workarounds:

### Workaround 1: Set LOCALE_ARCHIVE to point to the non-NixOS host distro's  `locale-archive` file
Note that this will only work if the `locale-archive` on the distro is in a format compatible with Nixpkgs' `glibc`; compatibility may break between versions of `glibc`.
```
? ~ ? env LOCALE_ARCHIVE=/usr/lib/locale/locale-archive fish --debug-level 5 -c exit ^| grep setlocale
<5> fish: init_locale() setlocale(): 'en_US.UTF-8'
```
### Workaround 2: Set LOCALE_ARCHIVE to the complete `locale-archive` file from Nixpkgs
This will always work, but it's a >100MB download.
```
? ~ ? env "LOCALE_ARCHIVE="(nix-build --no-out-link '<nixpkgs>' -A glibcLocales)"/lib/locale/locale-archive" fish --debug-level 5 -c exit ^| grep setlocale
<5> fish: init_locale() setlocale(): 'en_US.UTF-8'
```
### Workaround 3: Set LANG to C
This will always work, but you can't actually use the locale you want.
```
? ~ ? env LANG=C.UTF-8 fish --debug-level 5 -c exit ^| grep setlocale
<5> fish: init_locale() setlocale(): 'C.UTF-8'
```
