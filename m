From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python improvement: import all modules after the build is finished
Date: Wed, 27 Aug 2014 19:27:41 +0000
Message-ID: <3821.c53627050@nixpkgs.nixlore.dev>
In-Reply-To: <3821@nixpkgs.nixlore.dev>
References: <3821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3821#issuecomment-53627050
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if a module has side effects, like not only functions but
actual code that runs once the module is imported.

On Wed, Aug 27, 2014 at 7:58 PM, Domen Kožar notifications@github.com
wrote:

> It might be a good idea to import all module once a package is built. It
> will detect missing dependencies and other errors at build time.
> 
> One good reason for such behaviour is that pypy cffi verifier writes some
> files on first import. If we don't do this during build time, Nix throws
> permissions errors due to readonly store.
> 
> Sample code to get all modules for a package:
> 
> import pkgutil
> import email
> 
> package = email
> for importer, modname, ispkg in pkgutil.walk_packages(path=package.**path**,
>                                                       prefix=package.**name**+'.',
>                                                       onerror=lambda x: None):
>     print(modname)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/3821.

## 

www.debian.org - The Universal Operating System
