From: "kledis" <kledis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fail2ban is not adding iptables rules
Date: Wed, 05 Dec 2018 18:38:09 +0000
Message-ID: <51584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51584
X-GitHub-Login: kledis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chain INPUT (policy ACCEPT)
target     prot opt source               destination         
ACCEPT     all  --  anywhere             anywhere             state RELATED,ESTABLISHED
ACCEPT     tcp  --  216.125.0.0/16       anywhere             tcp dpt:ssh
ACCEPT     tcp  --  168.61.144.36        anywhere             tcp dpt:ssh
ACCEPT     tcp  --  anywhere             anywhere             tcp dpts:http:https
ACCEPT     all  --  216.125.0.0/16       anywhere            
ACCEPT     tcp  --  anywhere             anywhere             tcp dpt:domain
ACCEPT     udp  --  anywhere             anywhere             udp dpt:domain

Chain FORWARD (policy ACCEPT)
target     prot opt source               destination         

Chain OUTPUT (policy ACCEPT)
target     prot opt source               destination



● fail2ban.service - Fail2ban Service
   Loaded: loaded (/usr/lib/systemd/system/fail2ban.service; enabled; vendor preset: disabled)
   Active: active (running) since Wed 2018-12-05 18:31:32 UTC; 5min ago
  Process: 29002 ExecStop=/usr/bin/fail2ban-client stop (code=exited, status=0/SUCCESS)
  Process: 29007 ExecStart=/usr/bin/fail2ban-client -x start (code=exited, status=0/SUCCESS)
 Main PID: 29011 (fail2ban-server)
   CGroup: /system.slice/fail2ban.service
           └─29011 /bin/python /usr/bin/fail2ban-server --async -b -s /var/run/fail2ban...

Dec 05 18:31:29 albania systemd[1]: Starting Fail2ban Service...
Dec 05 18:31:32 albania fail2ban-client[29007]: Server ready
Dec 05 18:31:32 albania systemd[1]: Started Fail2ban Service.

Status
|- Number of jail:	1
`- Jail list:	sshd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51584
