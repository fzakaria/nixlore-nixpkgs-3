From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 21:23:15 +0000
Message-ID: <28228.c322068378@nixpkgs.nixlore.dev>
In-Reply-To: <28228@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#issuecomment-322068378
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You consider the aggregate as a single unit, which can be installed/removed. For example nixpkgs-mozilla repository would benefit from becoming such aggregate in the future, instead of doing complex work-around to redo the extend logic for such aggregation of overlays.

Right, but consider our example use case. As I understand it, you suggested that you create a file `overlays/nixos-overlays.nix` containing the overlays used in NixOS. But then these overlays can only be managed as a unit, even if they are logically separate (which they might well be, there is no particular reason why the set of overlays used in your NixOS configuration should be monolithic). But then this can't be managed. So a user who wants to have the same set of overlays in NixOS and outside isn't going to be able to use the tool to manage them, regardless.

Although, I wonder if it would be so hard to manage `overlays.nix` files if they were in a relatively simple format. I'm thinking of how Emacs will manage some parts of your `init.el` for you, despite that being code.

I actually find the argument about overlays being annoying to compose quite convincing. If it were easy to compose them then the mozilla overlay could just do that, but since we're pre-nixpkgs we can't provide an nice library function. So I guess it's somewhat nice to be able to distribute a list of overlays as well.

However, that's an argument for allowing files that are lists of overlays in `overlays`, I don't think it's necessarily an argument for not having `overlays.nix`. `overlays.nix` is still the only thing that gives you complete control over what overlays are used, and what order they're applied in. Anything that uses the directory sacrifices that.
