From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: gstreamer-0.10.36: 2 advisories
Date: Wed, 02 Oct 2019 08:48:07 +0000
Message-ID: <70097.c537398797@nixpkgs.nixlore.dev>
In-Reply-To: <70097@nixpkgs.nixlore.dev>
References: <70097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70097#issuecomment-537398797
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2016-9447 can be whitelisted, we specifically disable that plugin:
```
    # Fixes CVE-2016-9447
    # Does not actually impact NSF playback
    rm -v $out/lib/gstreamer-0.10/libgstnsf.so
```

CVE-2019-9928: https://gitlab.freedesktop.org/gstreamer/gst-plugins-base/commit/f672277509705c4034bc92a141eefee4524d15aa.patch
