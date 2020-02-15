From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-containers unit options could use lists
Date: Sat, 15 Feb 2020 14:25:31 +0000
Message-ID: <76620.c586595272@nixpkgs.nixlore.dev>
In-Reply-To: <76620@nixpkgs.nixlore.dev>
References: <76620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76620#issuecomment-586595272
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    systemd.services.docker-foo = {
      postStop = lib.mkAfter ''
        echo foo
      '';
    };
```
Unfortunately, it is not universal advice, as it won't work if there is already `ExecStopPost` defined.
