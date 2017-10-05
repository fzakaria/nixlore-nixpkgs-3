From: "carlsverre" <carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Keybase to 1.0.33
Date: Thu, 05 Oct 2017 01:55:04 +0000
Message-ID: <30098.c334337685@nixpkgs.nixlore.dev>
In-Reply-To: <30098@nixpkgs.nixlore.dev>
References: <30098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30098#issuecomment-334337685
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`keybase service` still works for me...  The pull reqs that I sent work fine and I have keybase + kbfs + keybase-gui + git-remote-keybase all working well on my NixOS machine.  This is what I have in my NixOS configuration:

```
    kbfs = {
      enable = true;
      mountPoint = "/keybase";
      extraFlags = [
          "-label kbfs"
          "-mount-type normal"
        ];
    };
```
https://github.com/carlsverre/nixos-configuration/blob/master/stained/services.nix#L20
