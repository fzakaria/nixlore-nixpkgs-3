From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: how to create nixos-container vlan for clustering test
Date: Mon, 17 Sep 2018 14:36:08 +0000
Message-ID: <46786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46786
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i create three container with ssh daemon server running:
i can ssh into them seperately.
as i want to test some clustering feature, i need to create a virtual network among them, 
so what's the thing i need to do?
```bash
  sudo nixos-container create airflow-001
  sudo nixos-container start airflow-001
  sudo nixos-container update airflow-001 --config '
    services.openssh.enable = true;
    users.users.root.openssh.authorizedKeys.keys = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILyRvYCjiWbWxCJylyXprFDZqarmOfX40k+UreNXPPLk"];
  '
  sudo nixos-container create airflow-002
  sudo nixos-container start airflow-002
  sudo nixos-container update airflow-002 --config '
    services.openssh.enable = true;
    users.users.root.openssh.authorizedKeys.keys = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILyRvYCjiWbWxCJylyXprFDZqarmOfX40k+UreNXPPLk"];
  '
  sudo nixos-container create airflow-003
  sudo nixos-container start airflow-003
  sudo nixos-container update airflow-003 --config '
    services.openssh.enable = true;
    users.users.root.openssh.authorizedKeys.keys = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILyRvYCjiWbWxCJylyXprFDZqarmOfX40k+UreNXPPLk"];
  '

[larluo@larluo-nixos:~/my-env]$ sudo nixos-container show-ip airflow-001
10.233.2.2
[larluo@larluo-nixos:~/my-env]$ sudo nixos-container show-ip airflow-002
10.233.3.2
[larluo@larluo-nixos:~/my-env]$ sudo nixos-container show-ip airflow-003
10.233.4.2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46786
