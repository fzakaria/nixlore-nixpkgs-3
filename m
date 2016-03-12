From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 8.4.0 -> 8.9.0
Date: Sat, 12 Mar 2016 20:39:26 +0000
Message-ID: <13742.c195805556@nixpkgs.nixlore.dev>
In-Reply-To: <13742@nixpkgs.nixlore.dev>
References: <13742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13742#issuecomment-195805556
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there something better than this to patch the shebangs?

``` sh
    files=$(grep -rl '/usr/bin/env ruby')
    for file in $files; do
      substituteInPlace $file --replace '/usr/bin/env ruby' '${ruby}/bin/ruby'
    done
```
