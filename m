From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Sat, 24 Mar 2018 13:28:24 +0000
Message-ID: <37252.c375889393@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#issuecomment-375889393
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, correct me if I am wrong. The problem is a documentation issue, and you are hoping to have a simpler type-checking system, and later figure out how to use it in the module system. Correct?

You believe there is a potential for a better solution than the module system types, in which case I am hopeful that you might be right. However, what I know is that the `types-simple` system is quite similar to what we used to have the early days of NixOS modules:

https://github.com/NixOS/nixpkgs/blob/0e333688cea468a28516bf6935648c03ed62a7bb/lib/types.nix

So, to address this documentation issue, maybe you can send me one question at a time, and I will do my best to answer them.  Then we can later reuse this log of question to make an FAQ or a proper documentation.

This way, you would be able to answer if you can build a better type-system than what we have currently, and this we will probably help figure out what are the requirements for implementing a type system for Nix.

Does that sounds like a good approach to you? We only commit to get a better understanding and documentation of the current type system, before discussing whether one is better than the other, and if there is a potential for replacing the current one by a better one.
