From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] [WIP] Nix Java/Maven environment
Date: Thu, 03 Mar 2016 01:01:50 +0000
Message-ID: <12770.c191520628@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770#issuecomment-191520628
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy yep, your program at https://github.com/NixOS/mvn2nix-maven-plugin/blob/6606b3b04def33d6f7944ac68dffa7ea80c998d2/src/main/java/org/nixos/mvn2nix/Mvn2NixMojo.java#L253 was also a great source of inspiration, thank you! I'm making a java runner for modules described through nix, with classloader, security-manager and thread-pool separation, to run multiple java programs within one vm: https://github.com/webnf/dwn
Now, first I adapted my existing tooling with a leiningen plugin https://github.com/webnf/lein-nix, but thinking about this again, it would actually make a lot of sense to generate the class paths through `mvn2nix`.

@NeQuissimus impressive, did you write all the dependencies out by hand? I like the Idea of bootstrapping maven. Even if pulling in another set of binary deps makes me sad, at least it should come in handy for anybody hacking on maven. Still, if (most of) the derivations could be generated through `mvn2nix` or similar, that would be a massive boon in my view.
