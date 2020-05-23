From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ventoy: init at 1.0.07
Date: Sat, 23 May 2020 23:02:31 +0000
Message-ID: <86382.c633151473@nixpkgs.nixlore.dev>
In-Reply-To: <86382@nixpkgs.nixlore.dev>
References: <86382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86382#issuecomment-633151473
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@filalex77 @symphorien The building from source instructions have been provided by upstream here: https://github.com/ventoy/Ventoy/blob/master/DOC/BuildVentoyFromSource.txt.

It will be difficult to do so as there are a lot of specific parts necessary for the compilation. And there are many hardcoded paths in the various install scripts. I ran `grep -R "/bin" *` in the source folder and this is what I got: https://pastebin.com/02Erknwt.

I am not too familiar with nixpkgs convention on binary packages, but I think it would be much more efficient to use the binary release provided by ventoy. If source code is really preferred, it would take a while to work through all the needed substitutions in the install scripts and other problems that might be encountered.
