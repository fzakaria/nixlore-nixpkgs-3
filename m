From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hangups: 0.4.4
Date: Sat, 07 Apr 2018 22:08:59 +0000
Message-ID: <38255.rc179929149@nixpkgs.nixlore.dev>
In-Reply-To: <38255.patch.53811622a7a5@nixpkgs.nixlore.dev>
References: <38255@nixpkgs.nixlore.dev> <38255.patch.53811622a7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38255#discussion_r179929149
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/hangups/default.nix b/pkgs/applications/networking/instant-messengers/hangups/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  propagatedBuildInputs = with pythonPackages; [ 
> +    ConfigArgParse 
> +    requests
> +    aiohttp
> +    ReParser
> +    appdirs
> +    urwid
> +    protobuf3_1

Please use `protobuf` and pin the version as for the packages above. You'll have to use
```
protobuf = super.protobuf.override {
  protobuf = protobuf3_1;
};
```
however and add `protobuf3_1` as an argument.
