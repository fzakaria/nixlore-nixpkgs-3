From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual: $ is used instead of # for commands that must be run as root
Date: Fri, 20 May 2016 22:23:43 +0000
Message-ID: <15073.c220732617@nixpkgs.nixlore.dev>
In-Reply-To: <15073@nixpkgs.nixlore.dev>
References: <15073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15073#issuecomment-220732617
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've recently started diving into NixOS and coming from Archlinux, I was slightly confused by the manual as to which commands require root and which commands can be invoked by normal users. The ArchWiki differentiates quite consistently between `#` (run command as root) and `$` (run command as normal user), which makes things easier.

Here is an excerpt from the [wiki editing guidelines](https://wiki.archlinux.org/index.php/Help:Style#Command_line_text), which I find sensible:

> - When using inline code […], no prompt symbol is to be represented, but any notes about permissions must be added explicitly to the surrounding text.
> - When using block code […], use `$` as a prompt for regular user commands; use `#` as a prompt for root commands.
> 
> > Note: Because `#` is also used to denote comments in text files, you should always make sure to avoid ambiguities, usually by explicitly writing to run the command or edit a text file.
> - The sentence introducing a command block should usually end with `:`.
> - Unless really necessary, prefer using:
> 
> ```
> # command
> ```
> 
> instead of writing:
> 
> ```
> $ sudo command
> ```
> - Do not use the root prompt and the sudo command together, like in:
> 
> ```
> # sudo command
> ```
> 
> The only exception is when sudo is used with the `-u` flag: in this case the prompt can match the others of the same code block, or default to `$`.
> 
> - Do not add comments in the same box of a command, for example:
> 
> ```
> # pacman -S foo  #Install package foo
> ```
> - Do not assume the user uses sudo or other privilege escalation utilities (e.g. gksu, kdesu).

The FreeBSD Handbook handles things similarly, where `#` denotes root and `%` denotes a normal user.

I don't know if there are explicit style guidelines for the NixOS manual, but if the above rules are acceptable, I can try to work on a PR based on them.
