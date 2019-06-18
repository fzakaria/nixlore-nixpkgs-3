From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: building java targets fails because bazel downloads ijar binary
Date: Tue, 18 Jun 2019 14:50:05 +0000
Message-ID: <63096.c503170756@nixpkgs.nixlore.dev>
In-Reply-To: <63096@nixpkgs.nixlore.dev>
References: <63096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63096#issuecomment-503170756
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It would be wonderful if that would work, as we don't have to keep specifying Nix provided toolchains. Making this work well might not be a trivial task, as you would most likely have to replicate autoPatchelfHook.
> 
> Yes. That's the most difficult solution.
> 
> > How would this allow it to find, say go or javac?
> 
> I don't understand. The only things I'm thinking about is that, instead of using `execute(arguments=foo)` we rewrite it as `execute(arguments=["path/to/a/known/ld/linker", call_to_which(foo[0])] + foo[1:])`.

I see what you mean now. I think the `autoPatchelfHook` is more elegant. Given the amount of work that might require, it might be prudent to just fix the immediate issue right now. @guibou would you be able to take a stab at it?
