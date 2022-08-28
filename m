From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: re2c failing to compile citing "suspicious ownership or permission"
Date: Sun, 28 Aug 2022 16:55:38 +0000
Message-ID: <82357.c1229506771@nixpkgs.nixlore.dev>
In-Reply-To: <82357@nixpkgs.nixlore.dev>
References: <82357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82357#issuecomment-1229506771
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this. Issue is next.

1. Take Microsoft github devcontainer as root
2. Build layered image of it
3. Derive new dockerfile and install nix into it.
4. You cannot install neither root nor multi.
5. Install under new user. It will tell to chown nix under him. Do it.
6. It will fail error same message.
7. chmod /nix with 
```
# not switch to user
RUN chown --recursive vscode:vscode /nix
# without this line, if our docker has prebuild nix stuff, nix fails to install
RUN chmod -R a+rwx /nix
```
8. Docker built.
9. nix build inside docker,
10. get subject error message.

So it is very clear for me that chmod and chown checks are incosystent. Neither it is is know what security level is expected.

UPDATE:
tried variations of this https://chmodcommand.com/chmod-755/ - no way
