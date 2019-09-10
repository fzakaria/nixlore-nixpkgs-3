From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Tue, 10 Sep 2019 02:26:17 +0000
Message-ID: <68020.rc322528626@nixpkgs.nixlore.dev>
In-Reply-To: <68020.patch.8925014b09c4@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev> <68020.patch.8925014b09c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#discussion_r322528626
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/module.nix b/nixos/doc/manual/module.nix
> @@ -0,0 +1,63 @@
> [...]
> +      declarations = map stripAnyPrefixes opt.declarations;
> +    };
> +  };
> +
> +  sources = lib.sourceFilesBySuffices ./. [".nix" ".xml"];
> +
> +  modulesDoc = builtins.toFile "modules.xml" ''
> +    <section xmlns:xi="http://www.w3.org/2001/XInclude" id="modules">

```suggestion
    <section xmlns="http://docbook.org/ns/docbook" xmlns:xi="http://www.w3.org/2001/XInclude" id="modules">
```
