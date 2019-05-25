From: "cryptix" <cryptix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocd-agent: 16.9.0-4001 -> 19.3.0-8959
Date: Sat, 25 May 2019 09:43:17 +0000
Message-ID: <61309.c495897606@nixpkgs.nixlore.dev>
In-Reply-To: <61309@nixpkgs.nixlore.dev>
References: <61309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61309#issuecomment-495897606
X-GitHub-Login: cryptix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I deployed these into nixops container and made a small pipeline that does it's job.

I'm fairly new to the gocd project so I'm not sure I can interpret the test failure but looking at [the log](https://logs.nix.ci/?key=nixos/nixpkgs.61309&attempt_id=db70c4d0-4a08-4aa5-897a-b1368b81ef58), it looks like it started but then there might be some API change.

```
...
gocd_agent: running command: nc -z localhost 8153
gocd_agent# Connection to localhost 8153 port [tcp/quantastor] succeeded!
gocd_agent: exit status 0
(0.06 seconds)
(274.06 seconds)
gocd_agent: waiting for unit ‘gocd-agent’
gocd_agent: running command: systemctl --no-pager show "gocd-agent"
gocd_agent: exit status 0
(0.44 seconds)
(0.44 seconds)
gocd_agent: waiting for success: curl localhost:8153/go/api/agents -H 'Accept: application/vnd.go.cd.v2+json' | /nix/store/ng0k22dgkj8wk1b4akiw0h8h51m4d8jp-jq-1.6-bin/bin/jq -e ._embedded.agents[0].uuid
gocd_agent: running command: curl localhost:8153/go/api/agents -H 'Accept: application/vnd.go.cd.v2+json' | /nix/store/ng0k22dgkj8wk1b4akiw0h8h51m4d8jp-jq-1.6-bin/bin/jq -e ._embedded.agents[0].uuid
gocd_agent#   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
gocd_agent#                                  Dload  Upload   Total   Spent    Left  Speed
100   201    0   201    0     0     55      0 --:--:--  0:00:03 --:--:--    55
gocd_agent: exit status 1
(3.84 seconds)
...
```

and then it repeats the same `curl .. | jq ..` over and over. So I guess that is [this line in the test](https://github.com/NixOS/nixpkgs/blob/62d4c2b34a10afea0365a70e6901a3fc888d9288/nixos/tests/gocd-agent.nix#L37). I'm not familiar with these yet but will try running them.

I'm also not sure if this needs #61310 first but it doesn't look like [the API](https://api.gocd.org/current/#get-all-agents) that is queried changed.
