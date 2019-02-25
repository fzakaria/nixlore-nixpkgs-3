From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a single vim plugin infrastructure
Date: Mon, 25 Feb 2019 13:47:50 +0000
Message-ID: <56338.c467016962@nixpkgs.nixlore.dev>
In-Reply-To: <56338@nixpkgs.nixlore.dev>
References: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-467016962
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's clear things up. All solutions basically use vim plugins. A vim plugin is directory added to $VIMRUNTIME to be loaded. 
Plugin managers added activation at runtime partially emulating Vim's behaviour (loading the plugin/*.vim files). So there might be differences.
Plugin managers added ways to specify hooks. And here the managers differ. Some of this is taken part of by nix eventually.
The managers have different behaviours such as Pathogen always running helptags  on startups which VAM does not.
Is it really getting simple if you drop targets? Because the installation phase should be the same.
And Pathogen / VAM etc already worked an was tested by me long time ago.
I personally use :VAMActivate name if I forgot a plugin sometimes and it just works.
So I cannot switch but I can keep private patches.

But is this a nix related problem? I tried getting in touch with authors, but collaboration seemed hard also because VAM was writetn first, then Shougos solution popped up 'not knowing about mine' then the many plug* like more simple solutions were written for fun or for more features such as introducing parallel fetching. VAM was VimL only to be as simple as possible. But it allows the a file with JSON lines to be configured so that parallel building can be implemented but this never happened.

The hooks (such as compile a .c file) do not depend on the manager eventually.

VAM has some plug like emulation layer, but does not support the many hooks the way the plug does.

The story doesn't end here there is Vim and nvim. And there are many language-server implementations.
The problem is the Vim community is divided and that's also caused by vim.sf.net not having a guide or best practice recommendation. 

Do what you want and what works for you. VAM is happy if you give a pair of name / store paths to plugins so should be trivial. VAM also introduced vim-pi trying to give each plugin a name so that dependencies can be specified (without version) because it was most simple to get the job done assuming that most people use latest versions anyway. VAM was inspired by NIX that a configuration should somewhat determine behavior. But its impossible because it can depend on loading order of plugins if you load plugins lazily.

Truly fixing this is beyond this discussion, because a plugin must have influence on Vim (eg with ruby/python). And then what to do if you have two plugins one using Py2 the other Py3 ? Vim plugins have history. There will always be some problems to be fixed which is why I introduced the possibilities to give vim a name such as vim-with-py-and-plugins so that you can put multiple variations in path.
