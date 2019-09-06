From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Fri, 06 Sep 2019 11:06:22 +0000
Message-ID: <68193.rc321685460@nixpkgs.nixlore.dev>
In-Reply-To: <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r321685460
X-GitHub-Login: edolstra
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

Hm, matching on an error message is a bad idea. Maybe introduce a new exception type?
