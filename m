From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove alias for udiskie
Date: Tue, 22 May 2018 22:13:01 +0000
Message-ID: <40941.c391157655@nixpkgs.nixlore.dev>
In-Reply-To: <40941@nixpkgs.nixlore.dev>
References: <40941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40941#issuecomment-391157655
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about setting
```
udiskie = abort "pythonPackages.udiskie has been replaced by udiskie"
```
in `python-packages.nix`?

EDIT: Doesn't work as this breaks `nix-env -qa`.
