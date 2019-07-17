From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 17 Jul 2019 18:04:35 +0000
Message-ID: <64989.c512505175@nixpkgs.nixlore.dev>
In-Reply-To: <64989@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#issuecomment-512505175
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for converting a python libray to an application, just create the library as a python-module, then in all-packages.nix you can do something to the effect of:
```
rotate-backups = with python3Packages; toPythonApplication rotate-backups;
```
