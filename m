From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update thunderbird-bin to version 24.5.0
Date: Thu, 01 May 2014 15:03:41 +0000
Message-ID: <2452.c41917893@nixpkgs.nixlore.dev>
In-Reply-To: <2452@nixpkgs.nixlore.dev>
References: <2452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2452#issuecomment-41917893
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not so sophisticated method for now; Bunch of Emacs works and shell commands.
1. Visit http://download-installer.cdn.mozilla.net/pub/thunderbird/releases/${version}/linux-x86_64 with Firefox.
2. Copy the text and paste it into Emacs.
3. Extract locales with regexp.
4. 

``` sh
  for locale in ar ast ... # enumerate locales
  do
    for arch in linux-x86_64 linux-i686
    do
      mkdir -p ${locale}/${arch}
      wget http://download-installer.cdn.mozilla.net/pub/thunderbird/releases/${version}/${arch}/${locale}/thunderbird-${version}.tar.bz2 -O ${locale}/${arch}/thunderbird-${version}.tar.bz2
    done
  done
```
1. `sha256sum */*/*`
2. Format result with Emacs and regexp.

We should automate above steps. `wget --recursive`, `sha256sum`, and `sed` will be sufficient.
