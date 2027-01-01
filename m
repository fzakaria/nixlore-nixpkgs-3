From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazygit: add shell completions
Date: Fri, 01 Jan 2027 23:14:16 +0000
Message-ID: <610329.c8293315490@nixpkgs.nixlore.dev>
In-Reply-To: <610329@nixpkgs.nixlore.dev>
References: <610329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610329#issuecomment-8293315490
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101231416.AF1wImyD-uywUTE2ofq1AIbOI3H8JEX-iOhcqvfLPec@z>

> [@kybe236](https://github.com/kybe236) Could you explain what kind autocompletion of is expected? I tried with `zsh` and couldn't get commands, flags etc. Only files in the current directory (as already in nixpkgs). It's possible that I am not testing properly

It should complete command flags. You have to load the Zsh completions first: `fpath+=(./result/share/zsh/site-functions); compinit`.

https://github.com/user-attachments/assets/45466eca-9b68-42bb-a802-37faf30bb896

Unfortunately, completion for the arguments of those flags isn't very good yet.
