From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to create nixos-container vlan for clustering test
Date: Tue, 18 Sep 2018 13:43:28 +0000
Message-ID: <46786.c422398433@nixpkgs.nixlore.dev>
In-Reply-To: <46786@nixpkgs.nixlore.dev>
References: <46786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46786#issuecomment-422398433
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i add bridge, it seem didn't take affect. i'm a newbie, what should i do?
```bash
sudo brctl addbr br0
sudo ifconfig br0 192.168.1.1

sudo nixos-container create airflow-001 --bridge br0 --config '
    services.openssh.enable = true;
    users.users.root.openssh.authorizedKeys.keys = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILyRvYCjiWbWxCJylyXprFDZqarmOfX40k+UreNXPPLk"];
  '
sudo nixos-container start airflow-001
sudo nixos-container create airflow-002 --bridge br0 --config '
    services.openssh.enable = true;
    users.users.root.openssh.authorizedKeys.keys = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILyRvYCjiWbWxCJylyXprFDZqarmOfX40k+UreNXPPLk"];
  '
sudo nixos-container start airflow-002

```
