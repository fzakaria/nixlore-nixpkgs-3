From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish shell segfaults trying to run script in a NixOS docker
Date: Fri, 12 Apr 2019 14:55:55 +0000
Message-ID: <59357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59357
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm trying to execute a fish script which runs fine on my local machine on NixOS, but fails in a NixOS docker. fish --version works in the docker and returns 3.0.2, but attempting to run a script results in many lines of the form.
```
<4> fish: Set status of job 2194 (test ...) to 0 using short circuit
<3> fish: Created job 2194 from command 'test -f /etc/fish/config.fish' with pgrp -2
<4> fish: Start job 2194, gid -2 (test -f /etc/fish/config.fish), COMPLETED, NON-INTERACTIVE
<5> fish: intern /etc/fish/config.fish
<5> fish: intern /etc/fish/config.fish
<5> fish: intern /etc/fish/config.fish
<5> fish: intern /etc/fish/config.fish
<5> fish: intern /etc/fish/config.fish
<4> fish: Skipping fork: no output for internal builtin 'test'
```
Full Log here:

https://gitlab.com/zenhaskell/infra-dockers/pipelines/56255895

Any script will fail with a segfault. Something as simple as
```
#!/usr/bin/env fish
echo "foo"
```
will fail.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59357
