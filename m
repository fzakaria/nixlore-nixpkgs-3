From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Provide users.setupHomeScript option
Date: Thu, 20 Aug 2015 15:01:53 +0000
Message-ID: <9073.c133042024@nixpkgs.nixlore.dev>
In-Reply-To: <9073@nixpkgs.nixlore.dev>
References: <9073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9073#issuecomment-133042024
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this is already kinda supported in NixOS since 8f50d803ef9c94fb82909e22b603982a0a522aea.

in configuration.nix:

```
environment.etc = [
  { source = ./software/config/vimrc;
    target = "skel/.vimrc"; }
  { source = ./software/config/zshrc;
    target = "skel/.zshrc"; }
}

security.pam.services.login.makeHomeDir = true;

users.extraUsers."me" = {
  uid = 1000;
  group = "mygroup";
  useDefaultShell = true;
  home = "/home/me";
  createHome = false; # !!!! this is the crux
};
```

And the home dir will be created the first time you login.
