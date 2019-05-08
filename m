From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] procs: init at 0.8.5
Date: Wed, 08 May 2019 14:52:36 +0000
Message-ID: <61137.rc282103864@nixpkgs.nixlore.dev>
In-Reply-To: <61137.patch.dd3b53ce79aa@nixpkgs.nixlore.dev>
References: <61137@nixpkgs.nixlore.dev> <61137.patch.dd3b53ce79aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61137#discussion_r282103864
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/procs/default.nix b/pkgs/tools/admin/procs/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  cargoSha256 = "1aq2nhspb9kp9mzj5550xph09qvd0ahlw246hcx2mqkr4frh64x0";
> +
> +  buildInputs = stdenv.lib.optional stdenv.isDarwin Security;
> +
> +  meta = with stdenv.lib; {
> +    description = "A modern replacement for ps written by Rust";
> +    homepage = https://github.com/dalance/procs;

Hint: We're probably going to retire unquoted URL syntax when RFC 45 is accepted.

```suggestion
    homepage = "https://github.com/dalance/procs";
```
