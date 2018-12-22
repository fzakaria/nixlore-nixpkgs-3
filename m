From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cardpeek: init at 0.8.4
Date: Sat, 22 Dec 2018 13:37:47 +0000
Message-ID: <52653.rc243736934@nixpkgs.nixlore.dev>
In-Reply-To: <52653.patch.9a96bfa0372c@nixpkgs.nixlore.dev>
References: <52653@nixpkgs.nixlore.dev> <52653.patch.9a96bfa0372c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52653#discussion_r243736934
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cardpeek/default.nix b/pkgs/applications/misc/cardpeek/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    buildInputs = [ glib gtk3 pcsclite lua5_2 curl readline ];
> +
> +    enableParallelBuilding = true;
> +
> +    meta = with stdenv.lib; {
> +      homepage = https://github.com/L1L1/cardpeek;
> +      description = "A tool to read the contents of ISO7816 smart cards";
> +      license = licenses.gpl3;

```suggestion
      license = licenses.gpl3Plus;
```

https://github.com/L1L1/cardpeek/blob/4aaa2fa676d58dfa927ef1db2216b97eee0eb463/main.c#L7-L10
