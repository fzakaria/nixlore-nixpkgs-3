From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/salt: restart on config changes
Date: Tue, 30 Oct 2018 15:39:23 +0000
Message-ID: <48499.c434351867@nixpkgs.nixlore.dev>
In-Reply-To: <48499@nixpkgs.nixlore.dev>
References: <48499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48499#issuecomment-434351867
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fine:

```console
sudo systemctl status salt-minion.service
● salt-minion.service - Salt Minion
   Loaded: loaded (/nix/store/gyibr8na6k3n44wa000c2d0ri6z3482i-unit-salt-minion.service/salt-minion.service; enabled; vendor preset: enabled)
   Active: active (running) since Tue 2018-10-30 15:08:12 GMT; 30min ago
 Main PID: 11807 (.salt-minion-wr)
    Tasks: 4 (limit: 4915)
   Memory: 80.3M
   CGroup: /system.slice/salt-minion.service
           ├─11807 /nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python2.7 /nix/store/v9jz3i2jlx72kqz55b5am7a7993bfznq-salt-2018.3.2/bin/.salt-minion-wrapped
           ├─11856 /nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python2.7 /nix/store/v9jz3i2jlx72kqz55b5am7a7993bfznq-salt-2018.3.2/bin/.salt-minion-wrapped
           └─11858 /nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python2.7 /nix/store/v9jz3i2jlx72kqz55b5am7a7993bfznq-salt-2018.3.2/bin/.salt-minion-wrapped

Oct 30 15:36:47 turingmachine salt-minion[11807]: [ERROR   ] DNS lookup or connection check of 'salt' failed.
Oct 30 15:36:47 turingmachine salt-minion[11807]: [ERROR   ] Master hostname: 'salt' not found or not responsive. Retrying in 30 seconds
Oct 30 15:37:17 turingmachine salt-minion[11807]: [ERROR   ] DNS lookup or connection check of 'salt' failed.
Oct 30 15:37:17 turingmachine salt-minion[11807]: [ERROR   ] Master hostname: 'salt' not found or not responsive. Retrying in 30 seconds
Oct 30 15:37:47 turingmachine salt-minion[11807]: [ERROR   ] DNS lookup or connection check of 'salt' failed.
Oct 30 15:37:47 turingmachine salt-minion[11807]: [ERROR   ] Master hostname: 'salt' not found or not responsive. Retrying in 30 seconds
Oct 30 15:38:17 turingmachine salt-minion[11807]: [ERROR   ] DNS lookup or connection check of 'salt' failed.
Oct 30 15:38:17 turingmachine salt-minion[11807]: [ERROR   ] Master hostname: 'salt' not found or not responsive. Retrying in 30 seconds
Oct 30 15:38:47 turingmachine salt-minion[11807]: [ERROR   ] DNS lookup or connection check of 'salt' failed.
Oct 30 15:38:47 turingmachine salt-minion[11807]: [ERROR   ] Master hostname: 'salt' not found or not responsive. Retrying in 30 seconds
```
