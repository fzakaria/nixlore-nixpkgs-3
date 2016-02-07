From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curl sources cannot be downloaded
Date: Sun, 07 Feb 2016 11:14:15 +0000
Message-ID: <12816.c180997006@nixpkgs.nixlore.dev>
In-Reply-To: <12816@nixpkgs.nixlore.dev>
References: <12816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12816#issuecomment-180997006
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used Github for i3blocks releases:

```
src = fetchurl {
    url = "https://github.com/vivien/i3blocks/releases/download/${version}/${name}.tar.gz";
    sha256 = "c64720057e22cc7cac5e8fcd58fd37e75be3a7d5a3cb8995841a7f18d30c0536";
};
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/i3/blocks.nix#L7-L10

The same can be applied to cURL I guess:

```
name = "curl-${version}";
version = "7.47.0";
u_name = "curl-${u_version};
u_version = "7_47_0";

src = fetchurl {
    url = "https://github.com/curl/curl/releases/download/${u_name}/${name}.tar.bz2";
    sha256 = "c64720057e22cc7cac5e8fcd58fd37e75be3a7d5a3cb8995841a7f18d30c0536";
};
```
