From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using PROMP_COMMAND in programs.bash.promptInit stopped working in vte terminals
Date: Fri, 23 Aug 2019 12:24:12 +0000
Message-ID: <67312.c524295587@nixpkgs.nixlore.dev>
In-Reply-To: <67312@nixpkgs.nixlore.dev>
References: <67312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67312#issuecomment-524295587
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The script does
> 
> ```
> PROMPT_COMMAND="__vte_prompt_command"
> ```
> 
> Should it do `PROMPT_COMMAND+=`?

I think this is the best solution. But it would require a change in `vte` upstream.

_Edit_: and the fix would be available for other systems too, where I use to have a similar problem when setting the bash prompt.
