From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/doc: Source links are broken, pointing at "release-19.09"
Date: Mon, 26 Aug 2019 09:26:06 +0000
Message-ID: <66917.c524789950@nixpkgs.nixlore.dev>
In-Reply-To: <66917@nixpkgs.nixlore.dev>
References: <66917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66917#issuecomment-524789950
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that it _is_ supposed to be the git revision, but it's falling back:

https://github.com/NixOS/nixpkgs/blob/86f31274eb5e26cdb9f062ac7cbf06514ead1491/doc/doc-support/lib-function-locations.nix#L3

```
nix-repl> lib.trivial.revisionWithDefault null
"3f6d0a981a56a55c47cdbdc5f44ddb0372d00909"
```

https://github.com/NixOS/nixpkgs/blob/86f31274eb5e26cdb9f062ac7cbf06514ead1491/lib/trivial.nix#L151-L160

```
$ cat /nix/var/nix/profiles/per-user/root/channels/nixos/.git-revision 
54c76638733ca5e85aefea3caefd3286e8b537c5
```

So why doesn't it work? :confused:
