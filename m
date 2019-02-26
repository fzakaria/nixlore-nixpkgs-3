From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a single vim plugin infrastructure
Date: Tue, 26 Feb 2019 12:36:32 +0000
Message-ID: <56338.c467421838@nixpkgs.nixlore.dev>
In-Reply-To: <56338@nixpkgs.nixlore.dev>
References: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-467421838
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

exactly dependency resolution is not really a problem since in practice there are no dependencies between vim plugins (except fugitive+rhubarb, ingosript library and quickfix.vim etc) so it can be done in nix directly. With neovim (which embeds a lua interpreter) we might see more lua-based plugins and a need to describe more dependencies but they might end up using luarocks mechanism anyway.
