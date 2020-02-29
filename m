From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sapi-python-client: init at 0.13.1
Date: Sat, 29 Feb 2020 18:03:37 +0000
Message-ID: <81184.rc386044743@nixpkgs.nixlore.dev>
In-Reply-To: <81184.patch.449cf15159c6@nixpkgs.nixlore.dev>
References: <81184@nixpkgs.nixlore.dev> <81184.patch.449cf15159c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81184#discussion_r386044743
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sapi-python-client/default.nix b/pkgs/development/python-modules/sapi-python-client/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    pname = "sapi-python-client"; 
> +    version = "0.1.3"; 
> +
> +    src = fetchgit { 
> +        url = "https://github.com/keboola/sapi-python-client.git"; 
> +        sha256 = "1zfxz9066ddpdmyxrwvns2v8kjn5dyyqgbiaai05k4ksrrf3zv22"; 
> +        rev = "0.1.3"; 
> +    };

please use github helper, pulls down just a tarball instead of git history
```suggestion
    src = fetchFromGitHub { 
        owner = "keboola";
        repo = pname;
        rev  = version;
        sha256 = "1zfxz9066ddpdmyxrwvns2v8kjn5dyyqgbiaai05k4ksrrf3zv2a"; 
    }; 
```
sha isn't right, but tha tcan be fixed
