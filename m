From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/samba: change options
Date: Sun, 07 Sep 2014 15:10:35 +0000
Message-ID: <3995.c54749449@nixpkgs.nixlore.dev>
In-Reply-To: <3995@nixpkgs.nixlore.dev>
References: <3995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3995#issuecomment-54749449
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp: configFile is used with environment.etc in the samba module. But what's probably used there is 'configFile' from the 'let' block, not the services.samba.configFile option. So yes, the "no effect" makes sense.

Is it normal to store passwords in smb.conf? (I don't have any.) If not, I think it should be in the nix store so that we get the ability to do rollbacks.

As for configFile vs configText... I actually prefer to have the config inline (mine is small). But I can use `configFile = pkgs.writeText ...` if configText is downvoted.

Btw, what about providing both configFile and configText? (Basically move readFile/writeText from configuration.nix and into nixos modules)
