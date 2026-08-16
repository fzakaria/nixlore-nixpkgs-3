From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 16 Aug 2026 23:36:16 +0000
Message-ID: <553364.c5310252701@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#issuecomment-5310252701
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816233616.qzwB-FYIkMo-I0v3I8T4oBS_xG87MrfwFhOLttMDcxQ@z>

> Splitting a string is one the worst things to require, in my book

I agree because it's brittle and slow

I also don't like the `loc` name which I guess means location, while we have "path" in `attrByPath` i.e.

As the tree data structure carry the path (which itself can be used to deduce `name`), and as people using it will also need to adapt their APIs from parsing a list to parsing an attrset, it seems fine to not carry the _legacy_ duplicated `name` and `loc`, BUT:

> "`<name>`" is not in attribute name position anywhere

You can call me a complete idiot but for a long time I didn't understand what this meant when I saw functions in NixOS search

I would be way more comfortable with it being a standard glob `*` **included** in the nested attrset path

---

I also think the `optionAttrSetToDocTree` name is bad, actually. I should not have it named this but I just named it that way because I copied from the legacy function.
`...AttrSet...`: I also handle `isOption`, so that's just wrong
`...To...`: I'm not sure? it doesn't really look like the trivial `to` conversion we have like `toJSON` and such. at this point it's closer to what I would name a `mk...` or a `get` in my own codebases, except if there are some rules about this naming in nixpkgs @roberth ?
- `...Doc...`: we can brand it "doc" if we really want but it's more or less _"just"_ the JSON-able representation of an option/attrset of options
- `...Tree`: that's what a nested attrset is and thus also the type of what a attrset of option also is, BUT then its JSON-able representation is also intuitively of the same type. However it doesn't account, again, that we handle (as we should) `isOption`, which would not produce a tree. so it's misleading in the same fashion of my first remark

`optionToDoc` is thus objectively at least more correct
We can make it be `mkOptionDoc`, but it might be confusing with `mkOption`/`mkOptionDefault`/`mkOptionType`.
So maybe then `getOptionDoc`? or if we get rid of the "doc" branding, it can be `getOption` `getOptionJSON`
There is also `toOptionDoc`
