From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Fri, 02 Oct 2020 06:44:39 +0000
Message-ID: <38535.c702557721@nixpkgs.nixlore.dev>
In-Reply-To: <38535@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#issuecomment-702557721
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I case anyone else comes across this, having problems with the right side of the promp (`RPS1`) showing up, even when the prompt is changed to something else (tested with the [pure](https://github.com/sindresorhus/pure) prompt theme):

This workround worked for me:
```nix
programs.zsh = {
  enable = true;
  sessionVariables = {
    RPS1 = ""; # Disable the right side prompt that "walters" theme introduces
  };
};
```
