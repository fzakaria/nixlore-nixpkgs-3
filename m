From: "BlessJah" <BlessJah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ansible missing (optional) dependency boto3/botocore
Date: Fri, 11 Aug 2017 19:20:01 +0000
Message-ID: <28171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28171
X-GitHub-Login: BlessJah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Ansible is missing boto3 and botocore dependency.

### Steps to reproduce

Execute following playbook (script). The keys does not matter, play will fail before keys are validated.
```
#!/usr/bin/env ansible-playbook
---
- hosts:
    - localhost
  tasks:
    - cloudformation:
        aws_access_key: abc
        aws_secret_key: wxyz
        stack_name: test
        state: absent
```

```
~/minimal-aws.playbook.yml 
 [WARNING]: Host file not found: /etc/ansible/hosts
 [WARNING]: provided hosts list is empty, only localhost is available
...
TASK [cloudformation] ********************************************************************************************************************************************************************************************
fatal: [localhost]: FAILED! => {"changed": false, "failed": true, "msg": "boto3 and botocore are required for this module"}
...
```

## Technical details

* System: (NixOS: 17.03, also unstable)
* Nixpkgs version:
    - nixos/unstable nixos-17.09pre111447.a7c8f5e419
    - nixos/17.03 nixos-17.03.1665.055e5c3578

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28171
