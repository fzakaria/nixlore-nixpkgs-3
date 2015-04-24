From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Errors in hooks (such as postUnpack) get ignored
Date: Fri, 24 Apr 2015 14:59:48 +0000
Message-ID: <7524.c95956184@nixpkgs.nixlore.dev>
In-Reply-To: <7524@nixpkgs.nixlore.dev>
References: <7524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7524#issuecomment-95956184
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes you are right, but I meant some construct like this:

```
    for hook in "_callImplicitHook 1 $hookName" "${dummy[@]}"; do
        set +e
        (set -e; _eval "$hook")
        RES=$?
        set -e
        return $RES
    done
```

Then we still have the possibility to try out different hooks until one succeeds but can catch errors inside of the hooks.
