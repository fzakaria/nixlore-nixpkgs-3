From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Sat, 24 Mar 2018 12:47:49 +0000
Message-ID: <37252.c375886881@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#issuecomment-375886881
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you describe what problems did you faced with the existing type system, which prevented you from extending it?

There were multiple pain points, mainly stemming from the tight integration with the module system:

A while ago I [tried implementing `sum` in `types.nix` and had a working check](https://github.com/Profpatsch/nixpkgs/blob/3f2a8394219f9fa29cc6b2556b9be7dba03bd125/lib/types.nix#L287), but for the love of me could not figure out how to implement the required `merge`, `getSubModules`, `getSubOptions`, … functions and what I need to implement them for. I wasn’t even sure whether they could be implemented for that type at all.

More importantly though, I haven’t been able to figure out how to use `types.nix` to check whether a value `v` is of a type `t`, because one has to invoke the module system somehow to do that. [Looking at the current implementation of `check-meta.nix`](https://github.com/NixOS/nixpkgs/pull/37252/files#diff-096a3f0fd04e519accb1cde6c483e72bL172) I’m not the only one (except I was aware that e.g. `list.check` does recursively check the elements of a list).

Even if we were to implement a function `checkType = type: val:` for the `types.nix` types by invoking the functions in `modules.nix` correctly, I wonder how much evaluation overhead the module merging and property discharging would cause. I can’t tell to be honest, because I haven’t been able to understand the implementation in `modules.nix`, even after revisiting it multiple times for multiple hours.

My strong preference would be to have a minimal type checking core with nice primitives and good structured, inspectable error messages (which I tried to create with `types-simple`) and use that to implement the type checks in `types.nix`/`modules.nix`/`options.nix`.
