From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Tue, 12 Feb 2019 15:43:07 +0000
Message-ID: <45670.c462810220@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-462810220
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I figured out how to test: `sudo nixos-rebuild switch -I nixpkgs=/home/gui/nixpkgs`  where nixpkgs is this repo/branch.

Howerver, the easyCert is not working for me. Here is my config:

per @tomberek comment above, localhost wont work, so I set an alternative name:

```nix
{
  networking = {
    extraHosts = "127.0.0.1 www.local";
  };

  kubernetes = {
    roles = ["master" "node"];
    easyCerts = true;
    masterAddress = "www.local";
  };
}

```

```
Feb 12 10:36:17 bob kfnkvmila18js53qszd68zby70x0sxmb-unit-script-certmgr-pre-start[13553]: 2019/02/12 10:36:17 [ERROR] cert: failed to fetch remote CA: {"code":7400,"message":"failed POST to https://www.local:8888/api/v1/cfssl/info: Post https://www.local:8888/api/v1/cfssl/info: dial tcp 127.0.0.1:8888: connect: connection refused"}
Feb 12 10:36:17 bob kfnkvmila18js53qszd68zby70x0sxmb-unit-script-certmgr-pre-start[13553]: Failed: {"code":7400,"message":"failed POST to https://www.local:8888/api/v1/cfssl/info: Post https://www.local:8888/api/v1/cfssl/info: dial tcp 127.0.0.1:8888: connect: connection refused"}
Feb 12 10:36:17 bob systemd[1]: certmgr.service: Control process exited, code=exited status=1
Feb 12 10:36:17 bob systemd[1]: certmgr.service: Failed with result 'exit-code'.
Feb 12 10:36:17 bob systemd[1]: Failed to start certmgr.
```

I can connect  to cfssl server without any problem via curl:

```
 curl -k -XPOST https://www.local:8888/api/v1/cfssl/info
{"success":false,"result":null,"errors":[{"code":400,"message":"unexpected end of JSON input"}],"messages":[]}
```
