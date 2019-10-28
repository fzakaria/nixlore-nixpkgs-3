From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: Init various coc extension plugins
Date: Mon, 28 Oct 2019 20:52:25 +0000
Message-ID: <64426.c547140741@nixpkgs.nixlore.dev>
In-Reply-To: <64426@nixpkgs.nixlore.dev>
References: <64426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64426#issuecomment-547140741
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea whether this comment will be noticed, but I want to gently and respectfully ask whether merging this PR in an incomplete state was the best course of action.

I don't know how many other people may have run into this problem, but I've spent about two days trying to figure out why there are coc extensions in the Nix repo that have no documentation on how to use them, no explanation of how they are loaded by coc, and ultimately (as I found out the hard way) don't work. This time is on top of the day or two that I spent figuring out why the coc plugin itself is available in Nixpkgs [even though coc's documentation says that I should use Plug](https://github.com/neoclide/coc.nvim). [Nix's relatively unhelpful wiki page on setting up vim](https://nixos.wiki/wiki/Vim) doesn't give a clear explanation of how the vim packages work, either.

I'm a newcomer to Nix and I've quickly become aware that I'm not the only one having a hard time with the documentation. I've been [trying to update the docs myself](https://github.com/NixOS/nix/pull/3159) as well [trying to contribute to vim plugins](https://github.com/NixOS/nixpkgs/pull/71972). I don't mean to sound ungrateful. I'm aware that most of us are doing this for free and that keeping docs up-to-date is a task that most people don't relish, especially when the code is in flux.

But why make things harder on new users by intentionally, knowingly merging broken code? Had I not stumbled on this PR by accident, I would still be scratching my head, wondering why the mainline Nixpkgs repo has these tantalizingly-named `coc-` packages that are essentially unusable. (Or some of them, anyway. FWIW, in the extensions that I tested, the problem is that we need overrides to add some kind of build step, as @teto [observed above](https://github.com/NixOS/nixpkgs/pull/64426#issuecomment-509059900).)

Thank you all for your hard work. I greatly appreciate it, and I hope that we can all make the UX more hospitable, especially for new users.
