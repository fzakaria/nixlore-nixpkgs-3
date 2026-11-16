From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 12:56:09 +0000
Message-ID: <553364.r5912974718@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#pullrequestreview-5912974718
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116125609.hes4lg9goXOu5BEaA9SlBV08ZGpjBaCvtnBRA29OB78@z>

Changes requested.

Thanks this initial attempt - when I started working with JSON Schema for form generation at fediversity, I similarly hoped things might just be easy. Your stated ambitions seem broader still tho (also including the IDE use-case), and I think these inputs may then need further testing across such use-cases.

More challenging yet, given you aren't necessarily owning the whole stack here, you may need to further take into account what can be achieved using standard JSON Schema versus what could be could be achieved using custom annotations, and how those might align with downstream needs, so as to design them to accommodate for their disparate needs, while ideally minimizing downstream work for them.

Such testing aside, a plan of attack here could then look like:

1. list out potential option/type keywords available on the nix side, and for each track their support - this will be needed for documentation anyway, while during implementation this may further serve to track progress on coverage, and implement what you hadn't yet there, where clear matches can be identified among keywords in the JSON Schema spec. heck, start documenting coverage on that one too. where JSON Schema leaves some leeway (e.g. `default` keyword that `SHOULD` rather than `MUST` be used with validating values), document how your design choices line up to your stated motivational use-cases.
1. once straightforward syntax-level matches have been exhausted, go over the keywords you did not have straight-forward JSON Schema equivalents for (e.g. `lib.types.check`?), and given the limited number of types in `lib.types`, for each of those see if they could be identified (like how you parse type names now) such that the information that got lost in translation could be expressed in JSON Schema's keywords on a case-by-case basis. this could for example help to get nix `ints.between` reflected in JSON Schema `minimum` and `maximum`, and could potentially utilize more of the JSON Schema fields you had failed to find direct equivalents for in step 1: `passwdEntry` could use JSON Schema `writeOnly`, formatted nix strings could have use for ([custom](https://ajv.js.org/guide/formats.html#user-defined-formats)) JSON Schema `format`s, `strMatching` could use JSON Schema `pattern` (note the gap between regex dialects calls for a [conversion](https://git.fediversity.eu/fediversity/fediversity/pulls/2341)), etc.
1. test your output with popular implementations of tools across your stated use-cases for various inputs, and document what types of inputs have and have not been tested with them. evaluate how the UX there aligns with what one would expect there.
1. depending on the outcome of the above step, resubmit your work for review, or look into how JSON Schema's custom [annotations](https://json-schema.org/blog/posts/custom-annotations-will-continue) / [formats](https://ajv.js.org/guide/formats.html#user-defined-formats) could play into that, and document how your design choices play into the different use-cases and stock implementation vs ones customized to utilize your additional metadata geared toward the nix use-case. if needed, potentially look into building reference implementations for such a stack satisfying your use-cases for nix, and document them so people will know how to get the intended experience.
