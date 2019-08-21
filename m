From: "j-piecuch" <j-piecuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkAliasOptionModule doesn't work if the newly created option doesn't have any definitions
Date: Wed, 21 Aug 2019 10:07:12 +0000
Message-ID: <63693.c523390993@nixpkgs.nixlore.dev>
In-Reply-To: <63693@nixpkgs.nixlore.dev>
References: <63693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63693#issuecomment-523390993
X-GitHub-Login: j-piecuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp I'm not sure I get this bidirectionality thing.

I think the current intuitive effect (i.e. not what actually happens in the code) of `mkAliasOptionModule` is for two option _names_ to "point" to the same _option_ -- basically the same thing as pointer aliasing in C.
For example, assume we have `mkAliasOptionModule [ "bar" ] [ "foo" ]`. If we think of `bar` and `foo` as just option _names_ pointing to the same underlying _option_, then this means:
1. All definitions of `bar` and `foo` are pooled together when determining the final value of the underlying option.
2. Evaluating `bar` should always yield the same result as evaluating `foo`, which should yield the value of the underlying option.

What happens in the actual code doesn't directly reflect what I've just written, but I think it has the same visible effect. Here's why:

Point 1 is achieved by the following code in `doRename`:
https://github.com/NixOS/nixpkgs/blob/aa9d7eedf255724eab6a086a8a81dfd23a805c4b/lib/modules.nix#L729
This has the effect of making every definition of `bar` count as a definition of `foo`.

Point 2 is achieved by the following code in `doRename`:
https://github.com/NixOS/nixpkgs/blob/aa9d7eedf255724eab6a086a8a81dfd23a805c4b/lib/modules.nix#L721
Since `use` is `id` in the case of `mkAliasOptionModule`, evaluating `bar` should yield __exactly__ the same result as evaluating `foo`. This doesn't happen in practice because of the bug this whole issue is about, which is fixed by #66407.
