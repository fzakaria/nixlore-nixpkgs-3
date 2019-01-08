From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 08 Jan 2019 05:55:12 +0000
Message-ID: <53599.c452184439@nixpkgs.nixlore.dev>
In-Reply-To: <53599@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#issuecomment-452184439
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything builds and `poetry` executes, though I haven't tested its function.

One weird thing I did notice is that the help menu is showing an absolute path to `poetry`.
```
Help:
 The help command displays help for a given command:
 
   python /nix/store/j5lbxb7g1xg210axcjsiw7l7zlm2f2id-python3.7-poetry-0.12.10/bin/.poetry-wrapped help list
 
 You can also output the help in other formats by using the --format option:
 
   python /nix/store/j5lbxb7g1xg210axcjsiw7l7zlm2f2id-python3.7-poetry-0.12.10/bin/.poetry-wrapped help --format=json list
 
 To display the list of available commands, please use the list command.
```

Tried setting `--argv0` to `poetry` as a hopeful fix, but to no avail.
