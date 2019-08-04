From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-terraform plugin breaks neovim's manifest generation.
Date: Sun, 04 Aug 2019 20:07:52 +0000
Message-ID: <65894.c518032243@nixpkgs.nixlore.dev>
In-Reply-To: <65894@nixpkgs.nixlore.dev>
References: <65894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65894#issuecomment-518032243
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is at least close to being an upstream bug. They should wrap it in a proper `augroup` that won't complain when the group doesn't exist already.

Still, I wonder why the group isn't created in the minimal configuration we launch for plugin manifest generation.
