From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (ZSH?) JAVA_HOME isn't set correctly when installed to the system profile
Date: Fri, 22 Sep 2017 15:19:55 +0000
Message-ID: <13653.c331477357@nixpkgs.nixlore.dev>
In-Reply-To: <13653@nixpkgs.nixlore.dev>
References: <13653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13653#issuecomment-331477357
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbarker this saves you the `sed` command and the `which` dependency:

```
export JAVA_HOME="${$(readlink -e $(type -p java))%*/bin/java}"
```
