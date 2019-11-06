From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] targetcli: 2.1.fb49 -> 2.1.51
Date: Wed, 06 Nov 2019 23:58:19 +0000
Message-ID: <67749.rc343390397@nixpkgs.nixlore.dev>
In-Reply-To: <67749.patch.6b3947255c8c@nixpkgs.nixlore.dev>
References: <67749@nixpkgs.nixlore.dev> <67749.patch.6b3947255c8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67749#discussion_r343390397
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/targetcli/default.nix b/pkgs/os-specific/linux/targetcli/default.nix
> @@ -2,17 +2,22 @@
> [...]
> +    sha256 = "0xrvby63i39rvi778bnvnxacghaix63q72vzxdc3i87ji1ki58hc";
>    };
>  
>    propagatedBuildInputs = with python.pkgs; [ configshell rtslib ];
>  
> +  postInstall = ''
> +    mkdir -p $out/share/man/man8
> +    cp targetcli.8 $out/share/man/man8/

```suggestion
    install -D targetcli.8 -t $out/share/man/man8/
```
And remove the line above.
