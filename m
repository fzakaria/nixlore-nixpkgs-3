From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java version shipped with android studio not runnable
Date: Thu, 08 Aug 2019 09:22:31 +0000
Message-ID: <66293.c519441012@nixpkgs.nixlore.dev>
In-Reply-To: <66293@nixpkgs.nixlore.dev>
References: <66293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66293#issuecomment-519441012
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not usually meant for user-interaction, but you could enter it like this (or use the built-in shell in android-studio):
```
[nix-shell:~/nixpkgs]$ cat $(which android-studio)
#!/nix/store/xfghy8ixrhz3kyy6p724iv3cxji088dx-bash-4.4-p23/bin/bash
/nix/store/86dvnjwrfs9vvwdn77gvs2r6b0ni6jjg-android-studio-stable-3.4.2.0-fhs-env/bin/android-studio-stable-3.4.2.0-fhs-env /nix/store/nzk9d8lrf834rpnf6kyfnx9p2llhxf1g-android-studio-stable-3.4.2.0/bin/studio.sh

[nix-shell:~/nixpkgs]$ /nix/store/86dvnjwrfs9vvwdn77gvs2r6b0ni6jjg-android-studio-stable-3.4.2.0-fhs-env/bin/android-studio-stable-3.4.2.0-fhs-env
android-studio-stable-3.4.2.0-fhs-env-chrootenv:ec@reidar:~/nixpkgs$ /nix/store/nzk9d8lrf834rpnf6kyfnx9p2llhxf1g-android-studio-stable-3.4.2.0/jre/bin/java -version
openjdk version "1.8.0_152-release"
```

Ah yes, that channel tag is enough, so I take everything back :)
