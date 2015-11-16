From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Naming of packages
Date: Mon, 16 Nov 2015 22:25:25 +0000
Message-ID: <11052.c157190753@nixpkgs.nixlore.dev>
In-Reply-To: <11052@nixpkgs.nixlore.dev>
References: <11052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11052#issuecomment-157190753
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haskell packages use the upstream names without any transformation. This causes plenty of trouble, btw, because we cannot have a package called "assert" or "type". Also, package names like "3d-graphics" seem to work at first glance, but there is no way to refer to that package in a function argument list:

```
{ "3d" = ...; }
```

is fine, but

```
 { "3d" } : ...
```

is not. So far, I deal with these issues by firmly looking the other way, i.e. packages with illegal names are simply broken. I'm not sure what else to do.
