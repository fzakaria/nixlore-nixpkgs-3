From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Metamath: init at 0.167
Date: Sat, 08 Dec 2018 23:55:38 +0000
Message-ID: <51764.rc240019969@nixpkgs.nixlore.dev>
In-Reply-To: <51764.patch.395b69a6a0cb@nixpkgs.nixlore.dev>
References: <51764@nixpkgs.nixlore.dev> <51764.patch.395b69a6a0cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51764#discussion_r240019969
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/metamath/default.nix b/pkgs/development/interpreters/metamath/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    description = "Interpreter for the metamath proof language";
> +    longDescription = ''
> +      The metamath program is an ASCII-based ANSI C program with a command-line
> +      interface. It was used (along with mmj2) to build and verify the proofs
> +      in the Metamath Proof Explorer, and it generated its web pages. The *.mm
> +      ASCII databases (set.mm and others) are also included in this derivation.
> +      '';
> +    homepage = "https://us.metamath.org";

> us.metamath.org uses an invalid security certificate.

It doesn't look like it is supposed to be accessed over HTTPS.

Also, Nix language has native support for URI types, so the preferred way is the following:
```suggestion
    homepage = http://us.metamath.org;
```
