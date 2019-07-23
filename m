From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kjv: init at unstable-2018-12-25
Date: Tue, 23 Jul 2019 18:25:31 +0000
Message-ID: <64565.rc306466743@nixpkgs.nixlore.dev>
In-Reply-To: <64565.patch.9e3253bb72f5@nixpkgs.nixlore.dev>
References: <64565@nixpkgs.nixlore.dev> <64565.patch.9e3253bb72f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64565#discussion_r306466743
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bontibon";
> +    repo = pname;
> +    rev = "fda81a610e4be0e7c5cf242de655868762dda1d4";
> +    sha256 = "1favfcjvd3pzz1ywwv3pbbxdg7v37s8vplgsz8ag016xqf5ykqqf";
> +  };
> +
> +  add-apocrypha = fetchpatch {

You can inline this in `patches` like
```
patches = [
  (fetchpatch {
    url = ...
    sha256 = ...
  })
];
```
