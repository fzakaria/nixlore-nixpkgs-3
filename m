From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Sat, 24 Mar 2018 12:00:35 +0000
Message-ID: <37252.c375880019@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#issuecomment-375880019
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch This new type definitions sound appealing as they are smaller than the NixOS one, because they to not have to deal with merging types nor extracting submodules.

However, It sounds painful and confusing to have both of them.

From what I understand, the only missing parts are the equivalent of the `product` without the requirement for submodules and Sum types. Still I do not see anything blocking an implementation of these for the existing type system.

Can you describe what problems did you faced with the existing type system, which prevented you from extending it?

@aszlig 
> it could also make sense to replace the type checking for the NixOS module system to use this instead (as it avoids the need to use tryEval for checking) on everything but submodules

There is no `tryEval` in the type, nor the module system. The check function will return if the type matches or not, and output an error message as it goes back with `addErrorContext`.
