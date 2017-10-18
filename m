From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default group for "normal" user
Date: Wed, 18 Oct 2017 15:24:01 +0000
Message-ID: <30427.c337628581@nixpkgs.nixlore.dev>
In-Reply-To: <30427@nixpkgs.nixlore.dev>
References: <30427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30427#issuecomment-337628581
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, look at this:

This is my user config
```nix
users.extraUsers.kubernetes = {
    extraGroups = [ "docker" ];
    isNormalUser = true;
    name = "kubernetes";
    uid = 1002;
  };
  users.extraUsers.nix = {
    extraGroups = [ "docker" ];
    isNormalUser = true;
    name = "nix";
    uid = 1003;
  };
  users.extraUsers.ruby = {
    extraGroups = [ "docker" ];
    isNormalUser = true;
    name = "ruby";
    uid = 1004;
  };
  users.extraUsers.scala = {
    extraGroups = [ "docker" ];
    isNormalUser = true;
    name = "scala";
    uid = 1001;
  };
  users.extraUsers.metron = {
    extraGroups = [ "docker" ];
    isNormalUser = true;
    name = "metron";
    uid = 1005;
  };
```

Now check this  (nequi is my user I mess around with, ignore that one):
All but `metron` were created on 17.03 (upgraded to 17.09).
`metron` was created on 17.09. I think something has changed in the permission set applied by default:

```bash
λ ls -la /home
drwx------ - kubernetes 25 Sep  8:50 kubernetes
drwxr-xr-x - metron     11 Oct  9:45 metron
drwxr-xr-x - nequi      18 Oct 11:11 nequi
drwx------ - nix        18 Oct  8:20 nix
drwx------ - ruby       28 Sep  7:34 ruby
drwx------ - scala      18 Oct 11:11 scala
```
