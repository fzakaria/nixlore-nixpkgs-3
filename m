From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munin: refactor package and add nixos service
Date: Sat, 19 Oct 2013 09:02:50 +0000
Message-ID: <1090.c26646427@nixpkgs.nixlore.dev>
In-Reply-To: <1090@nixpkgs.nixlore.dev>
References: <1090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1090#issuecomment-26646427
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

munin-cron.hosts is set like your example, I used copy and paste.
```
    munin-node.enable = true;
    munin-cron = {
      enable = true;
      hosts = ''
        [${config.networking.hostName}]
        address localhost
      '';
      #contact.email.command mail -s "Munin notification for ''${var:host}" user@example.invalid
      #extraGlobalConfig = ''
      #  contact.email.command ${pkgs.msmtp}/bin/msmtp -C /home/bfo/.msmtprc user@domain.invalid
      #'';
    };

```
Telnet is OK:
```
$ telnet localhost 4949
[...]
# munin node at nixos-laptop
```
nixos-laptop is my hostname, as output by `hostname`.

And the generated munin.conf file looks like this (just trimmed blank lines):
```
dbdir     /var/lib/munin
htmldir   /var/www/munin
logdir    /var/log/munin
rundir    /var/run/munin

[nixos-laptop]
address localhost
```
I loked at munin log files in /var/log/munin/ and I'm guessing that this WARNING is quite relevant:
```
$ tail -f /var/log/munin/.munin-update-wrapped.log
2013/10/19 11:00:02 [INFO]: Starting munin-update
2013/10/19 11:00:02 [INFO] starting work in 3982 for nixos-laptop/localhost:4949.
2013/10/19 11:00:02 [WARNING] Config node nixos-laptop listed no services for nixos-laptop.  Please see http://munin-monitoring.org/wiki/FAQ_no_graphs for further information.
2013/10/19 11:00:02 [INFO]: Munin-update finished for node nixos-laptop;nixos-laptop (0.02 sec)
2013/10/19 11:00:02 [INFO] Reaping Munin::Master::UpdateWorker<nixos-laptop;nixos-laptop>.  Exit value/signal: 0/0
2013/10/19 11:00:02 [INFO]: Munin-update finished (0.04 sec)
```
So there is "no services for nixos-laptop"... I'll take a look at http://munin-monitoring.org/wiki/FAQ_no_graphs.
