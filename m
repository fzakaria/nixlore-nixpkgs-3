From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin packages get linked with two different copies of system framework, causing strange runtime errors
Date: Wed, 05 Apr 2017 11:14:13 +0000
Message-ID: <12346.c291829667@nixpkgs.nixlore.dev>
In-Reply-To: <12346@nixpkgs.nixlore.dev>
References: <12346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12346#issuecomment-291829667
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some quick experiments on my macbook, looks promising IMO.

Details:
```
$ nix-instantiate --eval -E '(import <nixpkgs> {}).lib.nixpkgsVersion'
"17.09pre105020.bbbe24f469"

$ echo $DYLD_FRAMEWORK_PATH 

$ otool -l result-dev/bin/gtk-demo | grep -i corefoundation
         name /nix/store/0hpas287vbg3rskmh5cv8kczdjhmp3am-CF-osx-10.9.5/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (offset 24)
         name /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (offset 24)

$ nix-build '<nixpkgs>' -A gtk2.dev
$ ./result-dev/bin/gtk-demo 

$ nix-build '<nixpkgs>' -A xournal
$ ./result/bin/xournal 

$ nix-build '<nixpkgs>' -A tryton
$ ./result/bin/tryton 
```
These applications did start without any trouble in my case. Still it looks odd when I inspect the binaries with `otool`, that's not important for me though.
