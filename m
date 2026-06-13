From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 23:31:59 +0000
Message-ID: <513364.rc3408755024@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc3408666662@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc3408666662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408755024
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613233159.5ehByQZ0IXbJ6lNSbETGQ7io52-xPxahqd_PfJNW6HY@z>

> diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
> @@ -0,0 +1,414 @@
> [...]
> +    })
> +  ];
> +
> +  postPatch =
> +    # generic helper function to find and substitute strings
> +    # $1 is the search string, $2 its substitution
> +    ''
> +      findAndSubstitute(){

But that doesn't recursively search through a directory, does it?
