From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gengetopt is broken
Date: Wed, 20 Sep 2017 15:02:32 +0000
Message-ID: <28255.c330880310@nixpkgs.nixlore.dev>
In-Reply-To: <28255@nixpkgs.nixlore.dev>
References: <28255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28255#issuecomment-330880310
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the second known case when the configure script forces Bash into POSIX mode and breaks our wrappers; the first was here: https://github.com/NixOS/nixpkgs/issues/27475#issuecomment-317201058

In this case the fix is:
```
  postPatch = ''
    sed -e 's/set -o posix/set +o posix/' -i configure
  '';
```
