From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (ZSH?) JAVA_HOME isn't set correctly when installed to the system profile
Date: Fri, 22 Sep 2017 17:45:10 +0000
Message-ID: <13653.c331514997@nixpkgs.nixlore.dev>
In-Reply-To: <13653@nixpkgs.nixlore.dev>
References: <13653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13653#issuecomment-331514997
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus I'm so inured to `which` that I hadn't even thought of it as a dependency, but I can see that it is probably not something used much in Nix - I feel `sed` is probably more standard. I couldn't quite get your command to work and am not good enough with bash to easily fix, so I went with replacing `which` with `type -p` - thanks!:

```bash
export JAVA_HOME=$(readlink -e $(type -p javac) | sed  -e 's/\/bin\/javac//g')
```
