From: "uskudnik" <uskudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: Add autocomplete support for bash and zsh
Date: Wed, 05 Sep 2018 01:15:02 +0000
Message-ID: <46001.c418567160@nixpkgs.nixlore.dev>
In-Reply-To: <46001@nixpkgs.nixlore.dev>
References: <46001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46001#issuecomment-418567160
X-GitHub-Login: uskudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto @Mic92 So, I'm no zsh/zsh-completion expert but I made a bit of investigation and per my understanding there are two things in play: first is the underscore - per my understanding, we need to mark it with underscore so that zsh [recognizes it as a widget](http://zsh.sourceforge.net/Doc/Release/Completion-System.html):

> those beginning ‘_’ are called by the completion code. The shell functions of this set, which implement completion behaviour and may be bound to keystrokes, are referred to as ‘widgets’. These proliferate as new completions are required.

At least I couldn't find an explanation for filenames explicitly.

The second is that `hcloud`'s zsh completions are [missing a definition](http://zsh.sourceforge.net/Doc/Release/Completion-System.html#Autoloaded-files):

> When compinit is run, it searches all such files accessible via fpath/FPATH and reads the first line of each of them. This line should contain one of the tags described below. Files whose first line does not start with one of these tags are not considered to be part of the completion system and will not be treated specially.

Anyway, should work now :slightly_smiling_face: 

I'll be submitting a patch upstream but it might be a while before it it gets submitted so I propose we amend the file ourselves for the time being. I'll also submit a patch for restic since it doesn't seem to work for me either until I rename it to `_restic`.
