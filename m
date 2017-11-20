From: "BlessJah" <BlessJah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ansible missing (optional) dependency boto3/botocore
Date: Mon, 20 Nov 2017 14:21:10 +0000
Message-ID: <28171.c345709155@nixpkgs.nixlore.dev>
In-Reply-To: <28171@nixpkgs.nixlore.dev>
References: <28171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28171#issuecomment-345709155
X-GitHub-Login: BlessJah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have workaround:
```
#!/usr/bin/env ansible-playbook
---
- hosts:
    - localhost
  vars:
    ansible_python_interpreter: /home/blessjah/python-with-boto3.sh
  tasks:
    - cloudformation:
        aws_access_key: AK
        aws_secret_key: gB
        stack_name: testtest
        state: absent

```
```
#!/usr/bin/env nix-shell
#! nix-shell -p python27Packages.boto3 python27Packages.botocore ansible -i bash
python2 "${*}"
```
Unfortunately this is not valid:
```
  vars:
    ansible_python_interpreter: |
      /usr/bin/env nix-shell
      #! nix-shell -p python27Packages.boto3 python27Packages.botocore ansible -i bash
```
Because ansible will try to execute:
```
<127.0.0.1> EXEC /bin/sh -c '/usr/bin/env nix-shell
#! nix-shell -p python27Packages.boto3 python27Packages.botocore ansible -i python2.7 /home/blessjah/.ansible/tmp/ansible-tmp-1511186904.35-62479818495972/setup.py && sleep 0'
```
Executed manually it fails due to syntax error: `ansible_shell_interpreter` is split on spaces and put into list with single `'` around (thus having newline in `'nix-shell\n#!'` argument, which is invalid).
