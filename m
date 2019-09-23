From: "thundergolfer" <thundergolfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argo: 2.2.1 -> 2.3.0
Date: Mon, 23 Sep 2019 01:38:27 +0000
Message-ID: <69139.c533938516@nixpkgs.nixlore.dev>
In-Reply-To: <69139@nixpkgs.nixlore.dev>
References: <69139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69139#issuecomment-533938516
X-GitHub-Login: thundergolfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 

Confirm that `cd $(git rev-parse --show-toplevel) && nix-build -A argo` is showing me the same error: 

```
go/src/github.com/argoproj/argo/workflow/artifacts/hdfs/util.go:21:26: cannot use krbClient (type *"gopkg.in/jcmturner/gokrb5.v5/client".Client) as type *"github.com/colinmarc/hdfs/vendor/gopkg.in/jcmturner/gokrb5.v5/client".Client in assignment
builder for '/nix/store/wfpzhnc91l4mdk4jxz37y743nqqhpbhk-argo-2.3.0.drv' failed with exit code 1
```

I'm not familiar with this codebase so will need to take a bit of time to look into it.
