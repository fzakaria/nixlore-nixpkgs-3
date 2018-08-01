From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photon: init at 1.0.7
Date: Wed, 01 Aug 2018 13:52:05 +0000
Message-ID: <44269.c409581969@nixpkgs.nixlore.dev>
In-Reply-To: <44269@nixpkgs.nixlore.dev>
References: <44269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44269#issuecomment-409581969
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installing this with `nix-env`, it seems to look for `user-agents.txt` in the wrong place
```
[~/nixpkgs]$ photon -u http://nixos.org
      ____  __          __            
     / __ \/ /_  ____  / /_____  ____ 
    / /_/ / __ \/ __ \/ __/ __ \/ __ \
   / ____/ / / / /_/ / /_/ /_/ / / / /
  /_/   /_/ /_/\____/\__/\____/_/ /_/ 

Traceback (most recent call last):
  File "/nix/store/rbcakz87lxldn5a8blxvhbp2k7fx93xa-photon-1.0.7/share/photon/photon.py", line 188, in <module>
    with open(os.getcwd() + '/core/user-agents.txt', 'r') as uas:
IOError: [Errno 2] No such file or directory: '/home/me/nixpkgs/core/user-agents.txt'
```
