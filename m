From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Tue, 18 Feb 2020 14:58:54 +0000
Message-ID: <79877.c587501595@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-587501595
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re `include`: I'm not sure if I want to get used to the idea of such specific scoping rules. Regardless, as a feature it doesn't seem to interact with improving lookup error messages in Nix.

To take advantage of the (native) improved error messages, some refactoring is needed. This refactoring can be gradual and does not need to remove overriding. Radical changes like `include` and removing overriding can be discussed separately. Let's focus this discussion on the steps we can take to make the error message improvement happen.

From what I gather, the following needs to be done:
 - add a Levenshtein lookup function to Nix
 - use it in the error messages for attrset and potentially scope lookups
 - start avoiding `intersectAttrs` before attrset application

This doesn't necessarily mean I'm opposed to the more radical proposals. I'd just like us to make progress rather than tangle things up.

@Infinisil would you like to contribute this feature to `nix`?
