From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.secretstorage: 2.3.1 -> 3.1.0
Date: Wed, 12 Dec 2018 10:54:14 +0000
Message-ID: <51904.rc240966891@nixpkgs.nixlore.dev>
In-Reply-To: <51904.patch.851e2c7e212a@nixpkgs.nixlore.dev>
References: <51904@nixpkgs.nixlore.dev> <51904.patch.851e2c7e212a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51904#discussion_r240966891
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/secretstorage/default.nix b/pkgs/development/python-modules/secretstorage/default.nix
> @@ -1,23 +1,28 @@
> [...]
> +  version = "3.1.0";
>  
> -  src = fetchFromGitHub {
> -    owner = "mitya57";
> -    repo = "secretstorage";
> -    rev = version;
> -    sha256 = "1sjd2jjbxgkkxyrfwx89x0hsnn39w2cr2qkxbg1iz52znr4sqism";
> +  disabled = !(pythonAtLeast "3.5");

```suggestion
  disabled = pythonOlder "3.5";
```
