From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deprecate types.loaOf
Date: Sat, 15 Jun 2019 21:07:49 +0000
Message-ID: <63103.rc294059569@nixpkgs.nixlore.dev>
In-Reply-To: <63103.rc293718898@nixpkgs.nixlore.dev>
References: <63103@nixpkgs.nixlore.dev> <63103.rc293718898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63103#discussion_r294059569
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -318,7 +318,7 @@ rec {
>              def;
>          attrOnly = attrsOf elemType;
>        in mkOptionType rec {
> -        name = "loaOf";
> +        name = builtins.trace "types.loaOf is deprecated; use types.attrsOf instead" "loaOf";

Uhm, no it doesn't work when the set is missing the `name` attribute.
