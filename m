From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.gnupg.agent.enable = true generates warnings when .gnupg does not exist
Date: Wed, 02 Sep 2020 04:11:59 +0000
Message-ID: <29331.c685282396@nixpkgs.nixlore.dev>
In-Reply-To: <29331@nixpkgs.nixlore.dev>
References: <29331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29331#issuecomment-685282396
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On current unstable too (`nixos-20.09pre239318.c59ea8b8a0e`).

Creating `.gnupg` folder for root appears to solve the problem (`mkdir /root/.gnupg`).

I am running with:
```nix
programs.gnupg.agent = {
     enable = true;
     enableSSHSupport = true;
     pinentryFlavor = "curses";
  };
```
at `configuration.nix`.
