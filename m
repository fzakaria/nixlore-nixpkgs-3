From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve error message for (faulty) list in `buildInputs`
Date: Thu, 30 Mar 2017 09:20:32 +0000
Message-ID: <24462.c290352512@nixpkgs.nixlore.dev>
In-Reply-To: <24462@nixpkgs.nixlore.dev>
References: <24462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24462#issuecomment-290352512
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Improving the error message
Not sure to what extent this is possible. Outputting the whole set would be a mess, as it's pretty big and filled with derivations.

#### Introspection
If you're looking for functionality built in to nix, I think builtins.trace is your only option.

`nix-repl` tends to be helpful for this sort of thing. If you use `nix-repl '<nixpkgs>'` you can see that xorg is a set, and that it contains a variety of attributes including libraries, utilities, and the server itself. This is what I'd do myself if I had a problem like this.

#### Alternatively
As an alternative to introspection, you can inspect the source code. For the example of xorg, if you look at `all-packages.nix` you'll see that it refers to pkgs/servers/x11/xorg/default.nix`, which is a function to return a set containing all of the attributes.

#### Solving the problem
The stuff I wrote just here should probably be documented in the manual.
