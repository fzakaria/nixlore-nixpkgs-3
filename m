From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix perl package CatalystXScriptServerStarman (and indirectly, hydra)
Date: Fri, 19 Aug 2016 18:58:55 +0000
Message-ID: <17673.c241105587@nixpkgs.nixlore.dev>
In-Reply-To: <17673@nixpkgs.nixlore.dev>
References: <17673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17673#issuecomment-241105587
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's something else going wrong here:

```
slave1> . 192.168.122.87
hydra.> . 192.168.122.101
Warning: Permanently added '192.168.122.87' (ED25519) to the list of known hosts.
Warning: Permanently added '192.168.122.101' (ED25519) to the list of known hosts.
slave1> setting state version to 16.09
slave1> waiting for SSH...
Permission denied (publickey,password,keyboard-interactive).
hydra.> could not connect to ‘root@192.168.122.101’, retrying in 1 seconds...
Permission denied (publickey,password,keyboard-interactive).
hydra.> could not connect to ‘root@192.168.122.101’, retrying in 2 seconds...
Permission denied (publickey,password,keyboard-interactive).
hydra.> could not connect to ‘root@192.168.122.101’, retrying in 4 seconds...
Permission denied (publickey,password,keyboard-interactive).
hydra.> could not connect to ‘root@192.168.122.101’, retrying in 8 seconds...
Permission denied (publickey,password,keyboard-interactive).
error: unable to start SSH master connection to ‘root@192.168.122.101’
```
