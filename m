From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: prepare for python3 switch
Date: Mon, 29 Oct 2018 14:11:42 +0000
Message-ID: <48695.rc228940480@nixpkgs.nixlore.dev>
In-Reply-To: <48695.patch.74a9f06a0fb9@nixpkgs.nixlore.dev>
References: <48695@nixpkgs.nixlore.dev> <48695.patch.74a9f06a0fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48695#discussion_r228940480
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -1,30 +1,39 @@
> [...]
> +          owner = "matrix-org";
> +          repo = "matrix-synapse-ldap3";
> +          rev = "v${version}";
> +          sha256 = "0ss7ld3bpmqm8wcs64q1kb7vxlpmwk9lsgq0mh21a9izyfc7jb2l";
> +        };
>  
> -    checkInputs = with python2Packages; [ ldaptor mock ];
> +        propagatedBuildInputs = with super; [ service-identity ldap3 twisted ];

```suggestion
        propagatedBuildInputs = with self; [ service-identity ldap3 twisted ];
```
