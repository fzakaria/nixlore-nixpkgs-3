From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.invoke: 1.2.0 -> 1.3.0
Date: Tue, 20 Aug 2019 19:28:39 +0000
Message-ID: <67063.r277389909@nixpkgs.nixlore.dev>
In-Reply-To: <67063@nixpkgs.nixlore.dev>
References: <67063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67063#pullrequestreview-277389909
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM

Fabric executable is broken for python2/3 mixup reasons.
```
[nix-shell:~/.cache/nix-review/pr-67063]$ ./results/Fabric/bin/fab --help
Traceback (most recent call last):
  File "/nix/store/6c1nc3hn6wbkbm4sahsaf0c3gp05vr1h-python2.7-fabric-2.4.0/bin/.fab-wrapped", line 7, in <module>
    from fabric.main import program
  File "/nix/store/gaismk7zwkpvys6c8r16a6jhxxj1dlcw-python3.7-fabric-2.4.0/lib/python3.7/site-packages/fabric/__init__.py", line 3, in <module>
    from .connection import Config, Connection
  File "/nix/store/gaismk7zwkpvys6c8r16a6jhxxj1dlcw-python3.7-fabric-2.4.0/lib/python3.7/site-packages/fabric/connection.py", line 16, in <module>
    from paramiko.agent import AgentRequestHandler
  File "/nix/store/v1wryayrz7bn5a5k4nd83n7n97ansdbg-python3.7-paramiko-2.6.0/lib/python3.7/site-packages/paramiko/__init__.py", line 22, in <module>
    from paramiko.transport import SecurityOptions, Transport
  File "/nix/store/v1wryayrz7bn5a5k4nd83n7n97ansdbg-python3.7-paramiko-2.6.0/lib/python3.7/site-packages/paramiko/transport.py", line 90, in <module>
    from paramiko.ed25519key import Ed25519Key
  File "/nix/store/v1wryayrz7bn5a5k4nd83n7n97ansdbg-python3.7-paramiko-2.6.0/lib/python3.7/site-packages/paramiko/ed25519key.py", line 17, in <module>
    import bcrypt
  File "/nix/store/80496q7f2hajkj9iw46pqmhw5h401n9p-python3.7-bcrypt-3.1.7/lib/python3.7/site-packages/bcrypt/__init__.py", line 25, in <module>
    from . import _bcrypt
ImportError: cannot import name _bcrypt
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
