From: "Parasrah" <Parasrah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package elixir-ls
Date: Sat, 05 Sep 2020 04:51:24 +0000
Message-ID: <73231.c687549577@nixpkgs.nixlore.dev>
In-Reply-To: <73231@nixpkgs.nixlore.dev>
References: <73231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73231#issuecomment-687549577
X-GitHub-Login: Parasrah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured I'd take a crack at this myself, others can view it [here](https://github.com/NixOS/nixpkgs/compare/master...Parasrah:elixir-ls)

I didn't bother trying to build it from source because there is no way that I'm aware of to fetch hex dependencies for elixir projects right now that works reliably. I renamed the files to `elixir_ls_server.sh`, `elixir_ls_debugger.sh` and `elixir_ls_launch.sh`, and fixed the files to reference the correct paths given the name changes.

This does seem to have caused issues however, as the language server crashes after being launched and initialized by a language client. I think a potential solution is to create our own script that calls into those sh scripts so they don't have to live in `$out/bin` and therefore don't need to be renamed. That said I don't know when I'll get another chance to look into this so anyone is welcome to make their own attempt in the meantime.
