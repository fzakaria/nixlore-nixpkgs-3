From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add Babel (JavaScript transpiler) packages to nodePackages
Date: Wed, 14 Sep 2016 10:06:30 +0000
Message-ID: <18578.c246965852@nixpkgs.nixlore.dev>
In-Reply-To: <18578@nixpkgs.nixlore.dev>
References: <18578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18578#issuecomment-246965852
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the packages are OK for inclusion (e.g. babel-cli), but for others I'm not entirely sure whether they should be in Nixpkgs.

In principle, we should only include _end-user_ NPM packages in Nixpkgs (such as command-line tools), but not any libraries or plugins, unless they are used by non-NPM packages.

The biggest reason why we should exclude libraries/plugins is that NPM dependencies compose differently depending on their contexts. This is something npm2nix did not simulate very well. In contrast, node2nix does dependency management differently (and more accurately) and makes the inclusion of libraries more expensive. 

The second reason why not all packages can be included, is because node2nix composes entire dependency trees in one derivation, so it makes no sense to refer to them the "Nix way".

If you want to know more about NPM dependency "simulation" in Nix: I have written an elaborate blog post about this a while ago: http://sandervanderburg.blogspot.com/2016/02/managing-npm-flat-module-installations.html

Typically, babel plugins are supposed to be installed as devDependencies of a development project. A better workflow would be to directly use node2nix on a package.json file.

Consult the README.md file of node2nix for more information on how to use node2nix in development projects. I think section: 'Adding additional/global NPM packages to a packaging process' is particularly important -- it describes how to use grunt and grunt plugins. I think the same workflow applies to babel (and its corresponding plugins).

I also think that using node2nix on a package.json file is much more convenient than manually composing Nix expressions that refer to NPM library packages in Nixpkgs.

So to summarize: if you intend to use Nix for a Node.js development project, use node2nix on project-level to provide it the libraries it needs.
