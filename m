From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyre: init at 0.0.8
Date: Fri, 20 Jul 2018 20:27:46 +0000
Message-ID: <43212.c406717883@nixpkgs.nixlore.dev>
In-Reply-To: <43212@nixpkgs.nixlore.dev>
References: <43212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43212#issuecomment-406717883
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across this error when trying to use it:

```
$ pyre check
Uncaught exception:
  
  (Sys_error "/etc/localtime: No such file or directory")

Raised by primitive operation at file "pervasives.ml", line 389, characters 28-54
Called from file "src/zone.ml", line 343, characters 21-49
Called from file "src/core_zone.ml", line 160, characters 6-73
Called from file "camlinternalLazy.ml", line 27, characters 17-27
Re-raised at file "camlinternalLazy.ml", line 34, characters 4-11
Called from file "log.ml", line 94, characters 15-36
Called from file "log.ml", line 113, characters 2-27
Called from file "src/list.ml", line 557, characters 34-40
Called from file "service/serviceParser.ml", line 177, characters 6-84
Called from file "service/serviceParser.ml", line 222, characters 14-50
Called from file "command/commandCheck.ml", line 89, characters 23-72
Called from file "command/commandCheck.ml", line 209, characters 22-49
Called from file "src/command.ml", line 2734, characters 6-97
Called from file "src/exn.ml", line 113, characters 6-10
```

I can't find many references to `/etc/localtime` in the nix context, which isn't surprising; neither my non-NixOS nix container has it, nor my NixOS VM.
