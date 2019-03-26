From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/manual: clarify declarative packages section
Date: Tue, 26 Mar 2019 23:15:59 +0000
Message-ID: <57617.c476890844@nixpkgs.nixlore.dev>
In-Reply-To: <57617@nixpkgs.nixlore.dev>
References: <57617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57617#issuecomment-476890844
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me know if I read this right: the `pkgs` variable points to the `nixos` channel, but we can't access the `nixos` channel by name, because the user can only refer to variables passed into the scope of the Nix expression.

Suggested modification: 

> Note: the nixos prefix tells us that we want to get the package from the nixos channel and works only in CLI tools. In declarative configuration, use `pkgs` as a prefix, i.e. `pkgs.app_name_goes_here`. The reference, `pkgs`, is a variable name that refers to the `nixos` channel.

I'm thinking readers will interpret the word "variable" as the meaning of "variable" from the procedural programming paradigm (stored value), rather than the functional paradigm ("let" binding). The reader needs to be introduced to the nomenclature of let-bound variables when he/she first encounters the concept. The "alias" or "pointer" metaphor seems like a natural way to explain it. My sentence before my suggested modification would be a succinct way to let users know there's a difference. It's fairly unambiguous without getting too technical and jargony.

The use of "He-who-should-not-be-named" to refer to Voldemort in Harry Potter should be a good analogy, especially since Voldemort refers to another name, Tom Riddle, as well (the irony!).

> It is root's `nixos` channel.

Is the `nixos` channel owned by root? This would seem to imply that there is a `nixos` channel not owned by root. What's the story here?
