From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Salt-master: external_auth with pam authentication fails
Date: Mon, 06 Nov 2017 21:04:28 +0000
Message-ID: <31330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31330
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using `salt` on nixos, `pam` authentication does not work.

### Steps to reproduce
Using this configuration in /var/lib/salt/master.d/cirb.conf:
```
external_auth:
  pam:
    vagrant:
     - .*

```
I would get this error:
```
λ ~ → salt -a pam '*' -l trace test.ping                                                                        
[DEBUG   ] Reading configuration from /etc/salt/master
[DEBUG   ] Including configuration from '/var/lib/salt/master.d/cirb.conf'
[DEBUG   ] Reading configuration from /var/lib/salt/master.d/cirb.conf
[DEBUG   ] Using cached minion ID from /etc/salt/minion_id: nixos
[DEBUG   ] Missing configuration file: /home/vagrant/.saltrc
[TRACE   ] The required configuration section, 'fluent_handler', was not found the in the configuration. Not loading the fluent logging handlers module.
[TRACE   ] None of the required configuration sections, 'logstash_udp_handler' and 'logstash_zmq_handler', were found in the configuration. Not loading the Logstash logging handlers module.
[DEBUG   ] Configuration file path: /etc/salt/master
[WARNING ] Failed to open log file, do you have permission to write to /var/log/salt/master?
[WARNING ] Insecure logging configuration detected! Sensitive data may be logged.
[DEBUG   ] Reading configuration from /etc/salt/master
[DEBUG   ] Including configuration from '/var/lib/salt/master.d/cirb.conf'
[DEBUG   ] Reading configuration from /var/lib/salt/master.d/cirb.conf
[DEBUG   ] Using cached minion ID from /etc/salt/minion_id: nixos
[DEBUG   ] Missing configuration file: /home/vagrant/.saltrc
[DEBUG   ] MasterEvent PUB socket URI: /var/run/salt/master/master_event_pub.ipc
[DEBUG   ] MasterEvent PULL socket URI: /var/run/salt/master/master_event_pull.ipc
[DEBUG   ] Could not LazyLoad pam.auth: 'pam' __virtual__ returned False
The specified external authentication system "pam" is not available
```

## Technical details
I am wondering if there is a need for patch for this code: https://github.com/saltstack/salt/blob/develop/salt/auth/pam.py#L150

* Salt-version: salt 2017.7.1 (Nitrogen)
* System:  17.09.1813.bf3dbc2b38 (Hummingbird)
* Nix version: 1.11.15

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31330
