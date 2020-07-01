From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirage: init at 0.5.1
Date: Wed, 01 Jul 2020 17:23:39 +0000
Message-ID: <84150.rc448510300@nixpkgs.nixlore.dev>
In-Reply-To: <84150.r441062532@nixpkgs.nixlore.dev>
References: <84150@nixpkgs.nixlore.dev> <84150.r441062532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84150#discussion_r448510300
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cssselect2/default.nix b/pkgs/development/python-modules/cssselect2/default.nix
> @@ -1,28 +1,28 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "5c2716f06b5de93f701d5755a9666f2ee22cbcd8b4da8adddfc30095ffea3abc";
> +  src = fetchFromGitHub {
> +    owner = "Kozea";
> +    repo = "cssselect2";
> +    rev = "${version}";

```suggestion
    rev = version;
```
