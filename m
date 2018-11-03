From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Sat, 03 Nov 2018 20:10:55 +0000
Message-ID: <49415.c435617307@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-435617307
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my quick script btw:

```python
#!/usr/bin/env python3

import argparse
import sys
import os
import subprocess
import time

parser = argparse.ArgumentParser(description='Process some integers.')
parser.add_argument('-d', '--deployment', type=str, help='deployment name')
parser.add_argument('--machine-name', type=str, help='nixops machine name to --include')
parser.add_argument('--ssh-host', type=str, help='SSH connection string to connect to for running ps')
args = parser.parse_args()

deployment = args.deployment
machine_name = args.machine_name
ssh_host = args.ssh_host

consul_nix = "../../nix-channel/nixpkgs/nixos/modules/services/networking/consul.nix"
line_no = 182 - 1

def update_consul_file():
  with open(consul_nix) as f:
    consul_nix_lines = f.read().split('\n')

  line = consul_nix_lines[line_no]
  consul_nix_lines[line_no] = line[:len(line)-1] + ' -ui"'

  # print(consul_nix_lines[line_no])

  with open(consul_nix, 'w') as f:
    f.writelines('\n'.join(consul_nix_lines))

def deploy():
  subprocess.check_call(['./ops', 'deploy', '-d', deployment, '--include', machine_name])

def count_ui():
  ps_out = subprocess.check_output(['ssh', ssh_host, 'ps aux | grep "[c]onsul agent"'], universal_newlines=True)
  count = len([word for word in ps_out.split(' ') if word == '-ui'])
  return count


update_consul_file()
deploy()
initial_count = count = count_ui()
while True:
  update_consul_file()
  deploy()
  new_count = count_ui()
  print(new_count)
  if new_count == count:
    print("-ui count failed to change!")
    print("initial_count:", initial_count)
    print("new_count:", new_count)
    break
  count = new_count
```

I use it like ``./consul-debug.py --deployment mydeployment --machine-name node-1 --ssh-host root@node-1.example.com``
