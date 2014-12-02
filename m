From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.profile` never gets called
Date: Tue, 02 Dec 2014 18:21:51 +0000
Message-ID: <5200.c65277845@nixpkgs.nixlore.dev>
In-Reply-To: <5200@nixpkgs.nixlore.dev>
References: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-65277845
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may indeed be a misunderstanding of sort. However, the following

> subsequently gets passed to all child processes (including all usual shells)

is not occurring for some reason. When in a login shell, I indeed get the proper environment
established by `.profile`. However, after login (in desktop manager xfce in that instance), when
I launch a new terminal, the terminal does not get the proper environment as you suggest
it should. It would mean that none of the launched application gets the environment defined
by `.profile`.

On the `man bash` page, I could read the following:

> When  bash  is  invoked  as  an interactive login shell, or as a non-interactive shell with the --login option, it first reads and executes commands from the file /etc/profile, if that file exists.  After reading that file, it
>        looks for ~/.bash_profile, ~/.bash_login, and ~/.profile, in that order, and reads and executes commands from the first one that exists and is readable.  The --noprofile option may be used when the shell is started to  inhibit
>        this behavior.

`~/.bash_profile` or `~/.bash_login` are not part of my home directory.

The behavior I get is as if the `--noprofile` option is passed systematically to bash.

In any event, I already have a solution. However, it seem pretty unusual behavior to me.
