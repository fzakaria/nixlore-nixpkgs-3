From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox images have wrong time
Date: Mon, 07 May 2018 17:43:59 +0000
Message-ID: <40019.c387145353@nixpkgs.nixlore.dev>
In-Reply-To: <40019@nixpkgs.nixlore.dev>
References: <40019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40019#issuecomment-387145353
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok - I guess the problem is the timezone is set to UTC. I was under the impression that the VirtualBox extension pack would set this for me but other guests have the same problem.

It is solved by modifying configuration.nix:

```
time.timeZone = "America/Chicago";
```
