From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.IMAPClient: 0.13 -> 2.1.0
Date: Mon, 16 Mar 2020 22:49:13 +0000
Message-ID: <82752.rc393352237@nixpkgs.nixlore.dev>
In-Reply-To: <82752.patch.982ce69091a1@nixpkgs.nixlore.dev>
References: <82752@nixpkgs.nixlore.dev> <82752.patch.982ce69091a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82752#discussion_r393352237
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imapclient/default.nix b/pkgs/development/python-modules/imapclient/default.nix
> @@ -1,32 +1,35 @@
> [...]
>  
> +  propagatedBuildInputs = [ six ];
> +
> +  checkInputs = [ mock ];
> +
>    meta = with stdenv.lib; {
> -    homepage = https://imapclient.readthedocs.io/en/2.1.0/;
> +    homepage = https://imapclient.readthedocs.io/en/2.1.0;

don't include version information, and quote please (rfc 45)
```suggestion
    homepage = "https://imapclient.readthedocs.io";
```
