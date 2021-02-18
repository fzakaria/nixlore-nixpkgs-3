From: "jul1u5" <jul1u5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.shellFor with hoogle enabled fails with null dependencies
Date: Thu, 18 Feb 2021 18:33:14 +0000
Message-ID: <82245.c781550706@nixpkgs.nixlore.dev>
In-Reply-To: <82245@nixpkgs.nixlore.dev>
References: <82245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82245#issuecomment-781550706
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick response!

2. Yes, adding any dependency makes it work. Thanks, I haven't realised this.
3. I tried `developPackage`, but enabling `withHoogle` alone didn't seem to do anything, `hoogle` was not in the shell environment. I enabled `returnShellEnv` but the original error still occurs (value is null). Here is what I tried:
```
haskellPackages.developPackage {
  name = "project-name";
  root = ./.;

  returnShellEnv = true;
  withHoogle = true;
}
```
4. I will try to investigate, but I am not that familiar with nixpkgs codebase.
