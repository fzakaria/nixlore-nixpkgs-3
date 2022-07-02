From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub fails when the repo starts with "dot"
Date: Sat, 02 Jul 2022 20:02:22 +0000
Message-ID: <80109.c1172953187@nixpkgs.nixlore.dev>
In-Reply-To: <80109@nixpkgs.nixlore.dev>
References: <80109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80109#issuecomment-1172953187
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around it this way if that helps:

```nix
{
  home.file = {
    ".tmux.conf" = {
      source =
        let
          oh-my-tmux = pkgs.fetchFromGitHub {
            owner = "gpakosz";
            repo = ".tmux";
            rev = "b69ae7c1a4243afd02c5883a500c61218f6bbf3b";
            sha256 = "sha256-+lYEm72t/03q05RXbcMEHSCtXrXpDkRk9MDPnVLfvJE=";
            stripRoot = false;
          };
        in
        "${oh-my-tmux}/.tmux-${oh-my-tmux.rev}/.tmux.conf";
    };
  };
}
```
