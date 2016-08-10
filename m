From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maven can't be used directly
Date: Wed, 10 Aug 2016 13:21:16 +0000
Message-ID: <17603.c238864328@nixpkgs.nixlore.dev>
In-Reply-To: <17603@nixpkgs.nixlore.dev>
References: <17603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17603#issuecomment-238864328
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me, essentially unwrapping mvn :D
It does run into a node.js issue for my master branch checkout...

```
export JAVA_HOME="${$(readlink -e $(type -p java))%*/bin/java}"
$(readlink -e $(type -p mvn) | sed 's|bin/mvn|maven/bin/mvn|') compile
```

So I do think we will have to do something about the JAVA_HOME variable in the mvn wrapper...
