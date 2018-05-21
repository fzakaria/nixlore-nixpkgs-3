From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: unpin from old lua 5.1
Date: Mon, 21 May 2018 09:39:13 +0000
Message-ID: <40749.c390605105@nixpkgs.nixlore.dev>
In-Reply-To: <40749@nixpkgs.nixlore.dev>
References: <40749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40749#issuecomment-390605105
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @orivej for catching this. The cause seems to be that `vimNox` is built from a patched source tree for vim 7.3 from 2012 which was never updated and seems to require lua 5.1. 
(the resulting package's name is  `vim_configurable-8.1.0001` but it actually contains vim 7.3.315).
Unfortuately there's no newer version for the source at the listed URL. 

I'll pin `vimNox` to old lua for now but we should either update it or drop  from nixpkgs. And apparently no one has been interested in this package enough to update it since 2012...
