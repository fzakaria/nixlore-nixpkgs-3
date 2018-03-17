From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Sat, 17 Mar 2018 16:58:53 +0000
Message-ID: <36893.c373935682@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-373935682
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing we can do something like this, though it's pretty ugly:
```nix
  postInstall = ''
    substituteInPlace $out/lib/girepository-1.0/GWeather-3.0.typelib \
      --replace \
        $out/lib/libgweather-3.28.0/build/libgweather/libgweather-3.so.15 \
        $out/lib/libgweather-3.28.0/libgweather-3.so.15
  '';
```
At least to see if it gets things running.
