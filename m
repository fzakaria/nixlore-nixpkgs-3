From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/generators: Add toINI option for duplicate keys
Date: Tue, 10 Mar 2020 14:07:59 +0000
Message-ID: <82208.rc390338664@nixpkgs.nixlore.dev>
In-Reply-To: <82208.patch.575354babf19@nixpkgs.nixlore.dev>
References: <82208@nixpkgs.nixlore.dev> <82208.patch.575354babf19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82208#discussion_r390338664
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -76,10 +76,14 @@ rec {
> [...]
> -    in libStr.concatStrings (libAttr.mapAttrsToList mkLine attrs);
> +    mkKeyValue ? mkKeyValueDefault {} "=",
> +    listsAsDuplicateKeys ? false
> +  }:
> +  let mkLine = k: v: mkKeyValue k v + "\n";
> +      mkLines = if listsAsDuplicateKeys
> +        then k: v: map (mkLine k) (lib.toList v)
> +        else k: v: lib.singleton (mkLine k v);


```suggestion
        then k: v: map (mkLine k) (if isList v then v else [v])
        else k: v: [ (mkLine k v) ];
```

Let’s keep it traditional, I don’t believe those functions carry their weight.
