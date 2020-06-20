From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: validate password hashes
Date: Sat, 20 Jun 2020 20:07:31 +0000
Message-ID: <83171.c647040162@nixpkgs.nixlore.dev>
In-Reply-To: <83171@nixpkgs.nixlore.dev>
References: <83171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83171#issuecomment-647040162
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My servers(s) are also giving this warning, but they use SSH-only authentication. I've ignored the warning, deployed the update to them, and am still able to log in remotely.

Inspection with nix repl shows:

```
nix-repl> devices.talk.config.users.users.root.initialPassword
null

nix-repl> devices.talk.config.users.users.root.initialHashedPassword
"!"

nix-repl> devices.talk.config.users.users.root.password
null

nix-repl> devices.talk.config.users.users.root.hashedPassword
"!"
```
