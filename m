From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System partly frozen
Date: Thu, 07 Nov 2019 16:32:35 +0000
Message-ID: <72984.c551158006@nixpkgs.nixlore.dev>
In-Reply-To: <72984@nixpkgs.nixlore.dev>
References: <72984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72984#issuecomment-551158006
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>triggered a code path in elementary-code that revealed an issue in zeitgeist

i don't had code open

>electron app accessed your gpu causing havoc

i use atom with 3 windows open and many tabs, so that is possible. but it didn't happen before...

>Anything in coredumpctl?

yes! but a few minutes later... probably not the cause of the freeze but a result.

```
[davidak@ethmoid:~]$ coredumpctl info plymouthd
           PID: 201 (plymouthd)
           UID: 0 (root)
           GID: 0 (root)
        Signal: 11 (SEGV)
     Timestamp: Thu 2019-11-07 15:55:39 CET (1h 33min ago)
  Command Line: @lymouthd --mode=boot --pid-file=/run/plymouth/pid --attach-to-session
    Executable: /nix/store/44scmghnl8c7mr9lxw9hp0iakk0xhfkh-extra-utils/bin/plymouthd
 Control Group: /init.scope
          Unit: init.scope
         Slice: -.slice
       Boot ID: 12d97c916a34455aa2af9a3cea3708d2
    Machine ID: dd1e9e2d16924cb8a35cd512aca7127e
      Hostname: ethmoid
       Storage: none
       Message: Process 201 (plymouthd) of user 0 dumped core.
```

```
[davidak@ethmoid:~]$ coredumpctl dump plymouthd
...
Coredump entry has no core attached (neither internally in the journal nor externally on disk).
```
