From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.7 venv fails to create a venv
Date: Tue, 14 Jan 2020 17:33:36 +0000
Message-ID: <77614.c574287598@nixpkgs.nixlore.dev>
In-Reply-To: <77614@nixpkgs.nixlore.dev>
References: <77614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77614#issuecomment-574287598
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the other thing that could be happening is that a pip package from the outer scope exists, in which case you could just do:

```
nix-shell --pure -p python3Packages.virtualenv
```
and it will remove everything but what you specified, however, this will remove anything else you had in your previous env
