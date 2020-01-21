From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] string-machine: init at unstable-2020-01-20
Date: Tue, 21 Jan 2020 20:31:48 +0000
Message-ID: <74041.rc369227575@nixpkgs.nixlore.dev>
In-Reply-To: <74041.patch.2190500bb329@nixpkgs.nixlore.dev>
References: <74041@nixpkgs.nixlore.dev> <74041.patch.2190500bb329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74041#discussion_r369227575
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/string-machine/default.nix b/pkgs/applications/audio/string-machine/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "PREFIX=$(out)"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/jpcima/string-machine";
> +    description = "Digital model of electronic string ensemble instrument";
> +    maintainers = [ maintainers.magnetophon ];
> +    platforms = platforms.linux;

uses x86 specific extensions, please do one of the following
```suggestion
    platforms = intersectLists platforms.linux platforms.x86;
```
or
```suggestion
    platforms = [ "i686-linux" "x86_64-linux" ];
```
