From: "StratumWare" <StratumWare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.gnupg.agent.enable = true generates warnings when .gnupg does not exist
Date: Sat, 19 Aug 2023 17:06:47 +0000
Message-ID: <29331.c1685052451@nixpkgs.nixlore.dev>
In-Reply-To: <29331@nixpkgs.nixlore.dev>
References: <29331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29331#issuecomment-1685052451
X-GitHub-Login: StratumWare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this same error when trying to install Indy deb packages on 22.04:
```sudo gpg --no-default-keyring --keyring /etc/apt/keyrings/indy.gpg --keyserver keyserver.ubuntu.com --recv-keys CE7709D068DB5E88```
Solved with the obvious workaround, just by creating the directory.
