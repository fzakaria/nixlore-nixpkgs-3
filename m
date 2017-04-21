From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcron systab not loaded
Date: Fri, 21 Apr 2017 00:41:42 +0000
Message-ID: <25072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25072
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using fcron, the systab gets generated from the system cron commands just like any of the other crons but the logic that updates that in fcron appears to have stopped working in 17.03.  Looking in the module I see a commented out line that attempts to do it but when I run it by hand I receive an error about the file not being a regular file.

### Steps to reproduce

1. enable fcron—`services.fcron.enable; services.cron.disable;`
2. add a system cron entry—`services.cron.systemCronJobs = ...;`
3. after ensuring fcrontab is started check systab—`fcrontab -l -u systab`
4. use the systab loading command in the fcron unit to attempt to install systab
5. receive errors about not being a regular file

```
[root@elijah:~]# fcrontab -u systab /nix/store/zfcjd0hdl3slayqkghib8p5xnzx7c8c6-systab
2017-04-20 19:40:50 ERROR open_as_user(): file /nix/store/zfcjd0hdl3slayqkghib8p5xnzx7c8c6-systab is not a regular file: Success
2017-04-20 19:40:50 ERROR Could not open file /nix/store/zfcjd0hdl3slayqkghib8p5xnzx7c8c6-systab: Success
2017-04-20 19:40:50 ERROR fcron child aborted: this does not affect the main fcron daemon, but this may prevent a job from being run or an email from being sent.
```

Copying the file to another location via cat does make this work correctly so I'm not sure what the solution might be.

## Technical details

* System: 17.03.1016.c558d093ab (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.1016.c558d093ab"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25072
