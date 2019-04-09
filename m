From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packr: init at 2.1.0
Date: Tue, 09 Apr 2019 14:12:38 +0000
Message-ID: <59054.rc273512735@nixpkgs.nixlore.dev>
In-Reply-To: <59054.rc272800013@nixpkgs.nixlore.dev>
References: <59054@nixpkgs.nixlore.dev> <59054.rc272800013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59054#discussion_r273512735
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -10,6 +10,8 @@
>  # modSha256 is the sha256 of the vendored dependencies
>  , modSha256
>  
> +, modAttrs ? {}

I prefer `modAttrs` to be honest. Although allowing the users to provide their own go-modules derivation is quite powerful, it does add unnecessary complexity to a fairly simple build process.
