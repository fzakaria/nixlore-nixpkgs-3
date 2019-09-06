From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Fri, 06 Sep 2019 18:41:18 +0000
Message-ID: <68193.rc321862768@nixpkgs.nixlore.dev>
In-Reply-To: <68193.rc321685460@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.rc321685460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r321862768
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
> @@ -0,0 +1,588 @@
> [...]
> +               std::string(v.string.s).find('\n') != std::string::npos) {
> +      printMultiLineString(out, v);
> +    } else {
> +      ctx->state->forceValueDeep(v);
> +      out << v;
> +    }
> +  } catch (Error &e) {
> +    if (e.msg() == "The option `" + path + "' is used but not defined.") {

I refined this from Error to ThrownError, but I don't know how to refine it further. This is an error thrown from nix code (devel/nixpkgs/lib/modules.nix:329) not a place inside the nix interpreter where it would be straightforward to add another error type.
