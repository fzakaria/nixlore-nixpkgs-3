From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ansible still looking for own stuff in /usr/share
Date: Tue, 03 Mar 2015 21:04:00 +0000
Message-ID: <6650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6650
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[avn@bulldozer:pts/8]~/work/sandbox/spectrum-vagrant% ansible --private-key=/home/avn/.vagrant.d/insecure_private_key --user=vagrant --inventory-file=inventory/vagrant -vvvv all --sudo -m ping 
<192.168.42.103> ESTABLISH CONNECTION FOR USER: vagrant
<192.168.42.101> ESTABLISH CONNECTION FOR USER: vagrant
<192.168.42.102> ESTABLISH CONNECTION FOR USER: vagrant
<192.168.42.103> REMOTE_MODULE ping
<192.168.42.101> REMOTE_MODULE ping
<192.168.42.102> REMOTE_MODULE ping
192.168.42.103 | FAILED => module ping not found in /usr/share/ansible
192.168.42.102 | FAILED => module ping not found in /usr/share/ansible
192.168.42.101 | FAILED => module ping not found in /usr/share/ansible
```
Exporting ANSIBLE_LIBRARY=/nix/store/$hash-ansible-1.7.2/share/ansible helps, so I suspect it not completely patched.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6650
