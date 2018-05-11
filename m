From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moving Linux Kernels out of all-packages.nix
Date: Fri, 11 May 2018 23:34:53 +0000
Message-ID: <40190.c388510759@nixpkgs.nixlore.dev>
In-Reply-To: <40190@nixpkgs.nixlore.dev>
References: <40190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40190#issuecomment-388510759
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 👎 on this. These rename/move operations provide little benefit but cause a lot of problems (broken configurations, harder to cherrypick commits to release branches, etc.).

Is there any refactoring you would support in this area? Right now all-packages.nix is /huge/ and this seemed like a good place to cut stuff out. The kernels are all related & ideally interchangeable so a separate file definitely makes sense to me at least. At first, this would make cherry-picking harder, but over time it should be easier with the smaller file. Here is the block, for reference:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L13414-L13760

What are your thoughts on reducing all-packages.nix size in general? I haven't been here as long but it definitely feels unsustainable growth. There are some proposals to split it up into overlays or just intersecting attribute sets but those have never really gotten any traction. The 'moving' approach seemed like a more realistic & pragmatic option.
