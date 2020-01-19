From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatterino2: use wrapQtAppsHook, unstable-2019-05-11 -> v2.1.7, adopt as maintainer
Date: Sun, 19 Jan 2020 01:11:02 +0000
Message-ID: <77994.rc368257994@nixpkgs.nixlore.dev>
In-Reply-To: <77994.patch.4ef3f0e82e23@nixpkgs.nixlore.dev>
References: <77994@nixpkgs.nixlore.dev> <77994.patch.4ef3f0e82e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77994#discussion_r368257994
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
> @@ -1,28 +1,42 @@
> [...]
> +
>    src = fetchFromGitHub {
> -    owner = "fourtf";
> +    owner = "Chatterino";
>      repo = pname;
> -    rev = "8c46cbf571dc8fd77287bf3186445ff52b1d1aaf";
> -    sha256 = "0i2385hamhd9i7jdy906cfrd81cybw524j92l87c8pzrkxphignk";
> +    rev = version;

```suggestion
    rev = "$v${version};
```

please no letters in `version`.
