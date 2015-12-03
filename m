From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make fish easily configurable as a default shell
Date: Thu, 03 Dec 2015 06:13:05 +0000
Message-ID: <5331.c161527936@nixpkgs.nixlore.dev>
In-Reply-To: <5331@nixpkgs.nixlore.dev>
References: <5331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5331#issuecomment-161527936
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way to do this is with 'fenv', a fish function defined in the plugin-foreign-env package for Oh My Fish: https://github.com/oh-my-fish/plugin-foreign-env

The fenv function takes a bash command or a path to a bash script, runs it under bash, and then modifies the fish environment appropriately to match any environment variables that were set in the bash environment.

Fish also automatically escapes the output of subcommands in the appropriate way, so if we want to use the output of a command, as we would with ssh-agent, for example, without modifying anything to get fish code, we can do

`eval fenv (ssh-agent)`

or

`fenv 'eval $(ssh-agent)'`

or

`fenv eval `ssh-agent``

and so on. I think leveraging this function would be a good idea, but what's the best way to go about it? Should we arrange things so that "programs.fish.enable = true;" also installs oh-my-fish as well as the plugin for omf in a nixy way? Should we rip out the code from the package? Or maybe, should we just write a nix expression that installs the files for the functions, ripping them directly from git but arranging them in a different location (maybe globally)?

Edit: oh-my-fish also has a plugin which implements a function called 'export' that acts like bash's export, so you can just make those export calls and all is well.
