From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: datadog 6: logging agent
Date: Fri, 14 Sep 2018 16:37:38 +0000
Message-ID: <46660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46660
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Datadog6 also has a "logging agent" (see agent status) output, which returns: 
`Logs Agent is not running`. 

The expected response is that it is running when it is instructed to run via: 

```
    services.datadog-agent.extraConfig = {
      logs_enabled = true;
    };
```

### Steps to reproduce
```
agent status | grep 'Logs Agent is not running'
```

### Related people
@rvl @domenkozar 

## Technical details

`master`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46660
