From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python docs: add an example for a virtualenv and pip through nix-shell
Date: Thu, 12 Jan 2017 16:17:45 +0000
Message-ID: <21837.r16391708@nixpkgs.nixlore.dev>
In-Reply-To: <21837@nixpkgs.nixlore.dev>
References: <21837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21837#pullrequestreview-16391708
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

How to create a functioning `virtualenv` on Nix is a recurring question and it's good to address this in the manual. 

When including this example it should also describe the limitations of this method. E.g., how are you dealing with packages that have extension types, like `numpy`?

How do you make sure the paths in the store remain available? Will you add a gc root? And what happens when you `nix-shell` again but `nixpkgs` has updated?

Can you use additional packages from Nix? And if so, how do you deal with dependencies between packages in the `virtualenv` and packages in the store? E.g., you make package `a` available via Nix, and install `b` via `requirements.txt`.
