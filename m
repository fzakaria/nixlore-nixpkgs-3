From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocketchat-2.10.5: initial commit
Date: Sat, 21 Jul 2018 22:23:42 +0000
Message-ID: <39604.c406827232@nixpkgs.nixlore.dev>
In-Reply-To: <39604@nixpkgs.nixlore.dev>
References: <39604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39604#issuecomment-406827232
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer it's really a pain to use yarn2nix. It generates pinned dependencies in a nix expression with fetchurl's. Well that's good, I can refernce these sources and fetch them. But the problem arises when npm or yarn tries to use these sources. These pinned dependencies mostly don't have peerdeps/recursive deps. And useing npm/yarn in offline mode just wont work. Preferably I'd just export the contents of these .tgz files into node_modules, but the name of the packed directory sometimes doesn't match the expected node_modules name, sometimes because it's a git: dep or because the version tag is suffixed, so most safe would be to read package.json. Long story short, is there any success project on nixpkgs that uses either yarn2nix or node2nix, which is able to use npm modules in build? If so, I could have some reference to work with. Would love to get this PR merged, before it gets forgotten.

ADDED: Nevermind, I think I know how to do it :-) yarn2nix provides all the functions to replace package.json with a new one in offline mode, https://github.com/moretea/yarn2nix/blob/master/default.nix just seems this hasn't been done before
