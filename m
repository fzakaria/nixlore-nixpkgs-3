From: "winksaville" <winksaville@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update vim_configurable to vim 8.0005
Date: Wed, 21 Sep 2016 19:43:45 +0000
Message-ID: <18801.c248721178@nixpkgs.nixlore.dev>
In-Reply-To: <18801@nixpkgs.nixlore.dev>
References: <18801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18801#issuecomment-248721178
X-GitHub-Login: winksaville
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 are you saying we never want to apply the patch or we always want to apply the patch? 
Is this a problem with vim 8.005 only or with other builds too? For instance I noticed that vim/configurable.nix was using 7.4.826 where as previously vim/default.nix was using 7.4.1585.

Also, note the odd logic in line 75 with the 'or true':
    (stdenv.isDarwin && (config.vim.darwin or true))

I currently don't have a darwin environment setup so I'm unable to test.
