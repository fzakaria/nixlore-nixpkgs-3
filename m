From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Mon, 17 Apr 2017 23:16:56 +0000
Message-ID: <24610.rc111842370@nixpkgs.nixlore.dev>
In-Reply-To: <24610.patch.8c99aab3ea4a@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev> <24610.patch.8c99aab3ea4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r111842370
X-GitHub-Login: cstrahan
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

@Ericson2314 This might have been pointed out, but... I believe you can also do this to the same effect:

`cpuTypes.${name} or (throw "Unknown CPU type: ${name}")`

At least, if I'm not mistaken. Which is better is a matter of opinion, I suppose (though I guess it's also possible that one performs better than the other).
