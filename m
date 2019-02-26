From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a single vim plugin infrastructure
Date: Tue, 26 Feb 2019 08:46:37 +0000
Message-ID: <56338.c467349954@nixpkgs.nixlore.dev>
In-Reply-To: <56338@nixpkgs.nixlore.dev>
References: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-467349954
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think its wrong to 'settle on one' implementation. Rather we should focus on what we want.

What is VAM?
vim-pi package index with some hooks giving many vim plugins a name
vim-addon-manager allowing to specify folder locations of plugins as already done in the nix implementation but being able to fetch missing plugins as required using viml (which is serial not parallel ATM). It also supports lazy loading / activation as needed fetching dependencies.
dependencies are declared in an addon-info.json file just by name (JSON file).
the idea was to add hooks in an implementation independent way to the .json file.
But in real world it doesn't work because Windows is different from Linux from cygwin etc.
Lazy loading is important because some plugins have 5K lines of .viml and have been written before autoload was invented they sum up making vim startup slowly. its a feature you might want to have in some way.

So VAM allows to specify your plugins in a .txt file, then run viml code and have nix code which can be copy pasted to have your setup working almost sharing your setup unless special dependencies (ocaml) are required.

Despite it has been working even with .zip for Windows: http://vam.mawercer.de/
not many people picked it up.

It fails at 'plug related' hook configurations which is not a flaw, just a different configuration.

The problem we're talking about is not related to NIx. Hundreds of vim repositories have 4+ instructions about how to install a plugin .. Its a Vim community issue as well in some cases touching package manager issues (such as compiling ruby or ocaml related code).

If plugins are passed and namings are taken care of so that dependencies are found it would get the job done.

I don't say you have to use it. Just putting the question what features you care about.

Thus documentation about VAM and how to make ti work is easy:  pass {'name': nix-path} like and be done.

But there are many more things to be aware about. Eg vim-addon-nix implemented 1) checking (like syntastic) but I don't like syntastic because it ran code despite its name 2) goto import feature  3) some syntax for .nix files.

But today that the client-server protocol exists https://langserver.org/ maybe all but syntax should be moved in such implementation so that it can be shared for all editors.

To move forward I think it makes sense to create a list of 'features we want' and then think about 'how to implement them'. Eg teto says:

>>>lazy loading : can lead to problems if handled by the plugin manager, it should be handled by plugins<<<
WTF? A plugin manager is a plugin. But I agree there could be shared implementation. But lazy loading implies 'fetching sources' and then you get into the trouble how parallel should it be done and how many dependencies do you want (outside of nix). Thus should there be a 'nix only package manager'.

Just activating a path can already be done by VAM> There is function you can define mapping a plugin name to a path.

There are many 'universes' eg eclipse. Packaging eclipse plugins eventually doesn't make sense.
Fedora years back had a 5K script file to compile a very old version of Eclipse.
Downloading ecilpse just works.

So I want to draw attention that part of this problem is lack of 'commonly used dependency format'.
And this does not only apply to VIm, it applies to all packages. If there existed a hackage for everything all linux distros could benefit. But again -> disruptive things happen such as 'vscode' just working reasonably well for many cases.

I care about
* lazy loading to have fast startup time but also because I load some code per project only using local .vimrc
* manage dependencies in a simple way because I have much shared code for my plugins

What does 'testing' mean? When does a plugin work? Not many plugins ship with much testing code.

I once added  testing code to 3 different backup solutions and it got removed again. So eventually we should just put enough effort to keep things working.
