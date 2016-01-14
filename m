From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.zsh: allow override of history defaults
Date: Thu, 14 Jan 2016 10:08:22 +0000
Message-ID: <12328.c171594054@nixpkgs.nixlore.dev>
In-Reply-To: <12328@nixpkgs.nixlore.dev>
References: <12328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12328#issuecomment-171594054
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spwhitt Thanks for the reply. According to the implementation `fpath` only gets appended (`+=`) and not overwritten - which is a sane default behavior imho.

If one wishes to add more function paths (e.g. _oh-my-zsh_) then these can be appended in `interactiveShellInit` and the functions will be available in the interactive shell.
