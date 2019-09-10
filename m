From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Tue, 10 Sep 2019 09:44:55 +0000
Message-ID: <68193.rc322648531@nixpkgs.nixlore.dev>
In-Reply-To: <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r322648531
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
> @@ -0,0 +1,599 @@
> [...]
> +        } else if (v.type == tString && std::string(v.string.s).find('\n') != std::string::npos) {
> +            printMultiLineString(out, v);
> +        } else {
> +            ctx->state->forceValueDeep(v);
> +            out << v;
> +        }
> +    } catch (ThrownError & e) {
> +        if (e.msg() == "The option `" + path + "' is used but not defined.") {

Can you add a comment in lib/modules.nix that if this message is changed, then `nixos-option` needs to be updated as well.
