From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Fri, 20 Sep 2019 14:33:38 +0000
Message-ID: <68193.rc326657667@nixpkgs.nixlore.dev>
In-Reply-To: <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r326657667
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
> @@ -0,0 +1,618 @@
> [...]
> +    try {
> +        printValue(ctx, out, *findAlongAttrPath(ctx.state, path, ctx.autoArgs, root), path);
> +    } catch (Error & e) {
> +        out << describeError(e);
> +    }
> +}
> +
> +bool has_example(Context & ctx, Value & option)

nitpick:

```suggestion
bool hasExample(Context & ctx, Value & option)
```
