From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eolie: 0.9.35 -> 0.9.36
Date: Wed, 12 Sep 2018 07:05:52 +0000
Message-ID: <46560.rc216917514@nixpkgs.nixlore.dev>
In-Reply-To: <46560.patch.508e353fd42d@nixpkgs.nixlore.dev>
References: <46560@nixpkgs.nixlore.dev> <46560.patch.508e353fd42d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46560#discussion_r216917514
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/eolie/default.nix b/pkgs/applications/networking/browsers/eolie/default.nix
> @@ -1,45 +1,53 @@
> [...]
> +  ];
>  
> -  pythonPath = with python36Packages; [
> +  pythonPath = with python3.pkgs; [
>      beautifulsoup4
>      pycairo
>      pygobject3
>      python-dateutil

It also says:

```
[INFO] 2018-09-12 08:04:46 PyFxA missing: pip3 install --user pyfxa
[INFO] 2018-09-12 08:04:46 Cyrpto missing: pip3 install --user pycrypto
```

on startup. Is this something we should worry about?
