From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/77] Python package updates
Date: Sat, 03 Feb 2018 12:45:13 +0000
Message-ID: <34553.c362803645@nixpkgs.nixlore.dev>
In-Reply-To: <34553@nixpkgs.nixlore.dev>
References: <34553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34553#issuecomment-362803645
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to add typing to `buildInputs` only for Python 3.4 and below? For example by making it `null` otherwise? This could however lead to unsatisfied requirements. 

```
buildInputs = [ ] ++ optionals pythonOlder "3.5" [ typing ];
```
Other solution we use mostly for backports:
```
typing = if pythonAtLeast "3.5" then null else buildPythonPackage rec { ... };
```

> Wouldn't it make sense to remove all `name`s in the updated derivations?

Feel free to create a commit that removes all of them. These updates are generated automatically.
