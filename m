From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Sun, 17 May 2020 10:50:31 +0000
Message-ID: <88012.rc426246353@nixpkgs.nixlore.dev>
In-Reply-To: <88012.patch.aeaa93c7e705@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev> <88012.patch.aeaa93c7e705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#discussion_r426246353
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webbrowser/default.nix b/pkgs/applications/networking/browsers/webbrowser/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +in stdenv.mkDerivation rec {
> +  pname = "webbrowser";
> +  version = "29.0.0rc1";
> +
> +  src = fetchgit {
> +    url = "https://git.nuegia.net/webbrowser.git";
> +    rev = "fe8c1f5bb36bb5012bc72e6ee0b0b4d24c82619d";

```suggestion
    rev = version;
```
tags are preferred. I see that 29.0.0rc1 is 4 commits ahead of fe8c1f5bb36bb5012bc72e6ee0b0b4d24c82619d but that should be fine right?
