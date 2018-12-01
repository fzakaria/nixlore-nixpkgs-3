From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audit-tmpdir hook: use abspath matching on RPATH entries
Date: Sat, 01 Dec 2018 19:10:50 +0000
Message-ID: <51317.c443450360@nixpkgs.nixlore.dev>
In-Reply-To: <51317@nixpkgs.nixlore.dev>
References: <51317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51317#issuecomment-443450360
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multiple patterns can be added with -e. But with the -F option the only way I found (yet) to lock to start of string is the --line-regex option. But that fails to allow trailing chars after the match, since it matches whole lines.

```
$ echo "/build:/build/:/build/bar:/buildbar:/foo/build" | tr : '\n' | grep -F --line-regex -e "/build" -e "/build/"
/build
/build/
```

(Fails to match "/build/bar".)
