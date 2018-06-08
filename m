From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add sub-section for the nixpkgs manual Haskell section
Date: Fri, 08 Jun 2018 04:35:08 +0000
Message-ID: <41600.c395644021@nixpkgs.nixlore.dev>
In-Reply-To: <41600@nixpkgs.nixlore.dev>
References: <41600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41600#issuecomment-395644021
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for drawing attention to this, I didn't know about it.

We should mention that the `root` directory name has to be the same as the name of the haskell package.

One correction: I think `buildInputs = attrs.buildInputs // buildInputs;` is supposed to be `buildInputs = attrs.buildInputs ++ buildInputs;` ?

To conceptually explain what this feature is for, would it be fair to recommend putting the examples you've written into a `default.nix` file, and likening that file roughly to what you'd use a `stack.yaml` for if you were using stack instead of nix to set up the build environment?

I don't understand the purpose of the `buildInputs = [ zlib ];` part of the second example. I've been testing with libraries that depend on zlib (I'm building a project with scotty) and everything's been working fine without having to explicitly declare a zlib dependency anywhere in the nix setup.
