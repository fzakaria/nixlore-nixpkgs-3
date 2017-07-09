From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable debug symbols for all packages
Date: Sun, 09 Jul 2017 12:54:49 +0000
Message-ID: <18530.c313918318@nixpkgs.nixlore.dev>
In-Reply-To: <18530@nixpkgs.nixlore.dev>
References: <18530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18530#issuecomment-313918318
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevincox In that case the specific feature being discussed here is not clear. 

As a developer oriented user, I would like to:
1. run a program with a segfault
2. get a dialog that it has crashed
3. have an option in configuration.nix to say to automatically download debugging symbols on demand
4. see a beautiful back trace which in KDE's user interface has three stars or contains no question marks/hidden symbols in simple English.
5. purge these downloaded debugging symbols automatically after two weeks if free disk space is below 30%.

I can imagine an operator of a binary cache to want low operational costs, but it seems that with a properly designed Nix the costs are only dependent on the costs of S3, not of the server's attached storage.

I don't see why any user would ever be required to build packages. @volth apparently has reasons to believe there are still cases like that, but I don't see them.
