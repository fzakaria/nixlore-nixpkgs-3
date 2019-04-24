From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable: unable to use plugin syntax files
Date: Wed, 24 Apr 2019 11:59:06 +0000
Message-ID: <39364.c486198057@nixpkgs.nixlore.dev>
In-Reply-To: <39364@nixpkgs.nixlore.dev>
References: <39364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39364#issuecomment-486198057
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I followed @akavel's workaround as per @Azulinho's example, but I kept getting errors about duplicate entries in the runtimepath. The fix is to not set `packages.neovim-with-packages` (it's unnecessary now anyway, as all we're building the runtimepath ourselves instead of relying on it to generate packpath).
