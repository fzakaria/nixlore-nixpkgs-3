From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting containers is broken
Date: Thu, 19 Jul 2018 12:35:06 +0000
Message-ID: <43652.c406260782@nixpkgs.nixlore.dev>
In-Reply-To: <43652@nixpkgs.nixlore.dev>
References: <43652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43652#issuecomment-406260782
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, replacing the `kill` command in `ExecStop` with `machinectl poweroff` (for which `stop` is an alias) changes nothing.

Here's some more empirical data:
The deadlock error in `machinectl terminate` seems to happen only when the command is run inside of a service script.

This loop consistently fails on my system after a few iterations, with errors in (4) and (5):
```bash
while true; do
    echo run
    systemctl stop container@dev
    systemctl start container@dev || break
done
```
When called this way, `machinectl` never fails with a deadlock error. Also, the container start is always successful:
```bash
while true; do
    echo run
    systemctl stop container@dev
    machinectl terminate dev # => No machine 'dev' known
    systemctl start container@dev || break
done
```
As described above, sleeping fixes starting, too:
```bash
while true; do
    echo run
    systemctl stop container@dev
    sleep 0.003
    systemctl start container@dev || break
done
```
