From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clarify error message of 'assigning to top-level attribute'
Date: Tue, 31 Dec 2019 13:41:37 +0000
Message-ID: <76702.rc362217108@nixpkgs.nixlore.dev>
In-Reply-To: <76702.patch.43ef3a8d003f@nixpkgs.nixlore.dev>
References: <76702@nixpkgs.nixlore.dev> <76702.patch.43ef3a8d003f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76702#discussion_r362217108
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -123,7 +123,7 @@ rec {
>      if m ? config || m ? options then
>        let badAttrs = removeAttrs m ["_file" "key" "disabledModules" "imports" "options" "config" "meta"]; in
>        if badAttrs != {} then
> -        throw "Module `${key}' has an unsupported attribute `${head (attrNames badAttrs)}'. This is caused by assignments to the top-level attributes `config' or `options'."
> +        throw "Module `${key}' has an unsupported attribute `${head (attrNames badAttrs)}'. This is caused by introducing a top-level `config' or `options' attribute. Add configuration attributes immediately on the top level instead, or move all of them (including `${key}`) into the explicit `config' attribute."

```suggestion
        throw "Module `${key}' has an unsupported attribute `${head (attrNames badAttrs)}'. This is caused by introducing a top-level `config' or `options' attribute. Add configuration attributes immediately on the top level instead, or move all of them (namely: ${toString (attrNames badAttrs)}) into the explicit `config' attribute."
```
