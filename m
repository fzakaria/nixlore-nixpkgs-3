From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua*Packages TLS updates
Date: Wed, 22 May 2019 07:43:19 +0000
Message-ID: <61818.c494691296@nixpkgs.nixlore.dev>
In-Reply-To: <61818@nixpkgs.nixlore.dev>
References: <61818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61818#issuecomment-494691296
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you feel confident enough to merge it, let's do it, I will investiage the issue later.
luarocks makes some assumptions on how paths are searched, so for instance if it finds X/include, it will look for the lib in X/lib and ignore Y/lib (or something along these lines IIRC) which is why sometimes it's necessary to specify manually the folders like
```
    extraConfig = ''
      variables = {
        LIBUUID_INCDIR="${pkgs.lib.getDev pkgs.libuuid}/include";
        LIBUUID_LIBDIR="${pkgs.lib.getLib pkgs.libuuid}/lib";
      }
    '';
```
upstream didn't seem too excited about "fixing" this. so maybe I could do it in our fork.
