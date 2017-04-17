From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Mon, 17 Apr 2017 23:55:49 +0000
Message-ID: <24610.rc111846838@nixpkgs.nixlore.dev>
In-Reply-To: <24610.rc111842370@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev> <24610.rc111842370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r111846838
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -0,0 +1,173 @@
> [...]
> +                           vendor ? assert false; null
> +                         , kernel
> +                         , # Also inferred below
> +                           abi    ? assert false; null
> +                         } @ args: let
> +    getCpu = name:
> +      attrByPath [name] (throw "Unknown CPU type: ${name}")
> +        cpuTypes;

That's true and nicer. And those functions can be inlined too. Blame @nbp who originally wrote the code a decade ago https://github.com/NixOS/nixpkgs/commit/56ed820f84101fc7b7cc47cbb1f57e616f35ac73 :D:D:D
