From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: datadog module version 6: Configuration of modules is not idempotent
Date: Mon, 10 Sep 2018 09:26:22 +0000
Message-ID: <46470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46470
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A directory `process.d` continues to exist after configuration has been updated destroying the main reason for using NixOS in the first place (idempotence).

### Steps to reproduce
Add
```
    services.datadog-agent.checks = {
      process = {
        init_config = null;

        instances = [
          {name = "ssh";
            search_string= ["ssh" "sshd"];
          }
        ];
      };
};
```

Rebuild machine and then set 
```
  services.datadog-agent.checks = {};
```

`stat /etc/datadog-agent/conf.d/process.d` will return the file. 

Expected exit status of the above command is `1` (a state in which `/etc/datadog-agent/conf.d/process.d` does not exist). 

## People
@rvl 
@domenkozar 

## Technical details

Applicable to every NixOS version ever released, AFAIK.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46470
