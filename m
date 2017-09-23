From: "res0nat0r" <res0nat0r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 2016.11.5 -> 2017.7.1
Date: Sat, 23 Sep 2017 20:33:52 +0000
Message-ID: <29626.c331668234@nixpkgs.nixlore.dev>
In-Reply-To: <29626@nixpkgs.nixlore.dev>
References: <29626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29626#issuecomment-331668234
X-GitHub-Login: res0nat0r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it looks like the current version of salt `salt-2016.11.5`  is broken too:
```bash
$ salt --version
salt 2016.11.5 (Carbon)

$ salt-unity
Traceback (most recent call last):
  File "/nix/store/sr3za0jbchl9f73n5yp68ckqkgld0l1f-salt-2016.11.5/bin/.salt-unity-wrapped", line 8, in <module>
    from salt.scripts import salt_unity
ImportError: cannot import name salt_unity
```
This is a magic wrapper script to bring all of the other commands together under one command that can be used, I'm guessing that the Nix install / wrapper magic isn't quite working as this script is slightly different than the rest.

https://github.com/saltstack/salt/blob/v2016.11.5/scripts/salt-unity
