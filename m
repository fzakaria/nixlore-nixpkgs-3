From: "kubaracek" <kubaracek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken GCE webui SSH access
Date: Wed, 19 Jun 2019 14:29:10 +0000
Message-ID: <38621.c503585463@nixpkgs.nixlore.dev>
In-Reply-To: <38621@nixpkgs.nixlore.dev>
References: <38621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38621#issuecomment-503585463
X-GitHub-Login: kubaracek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fighting with this for the second day. Not only the webui ssh but oslogin in general. Not sure if it's related but my google-accounts-deamon.service is complaining that it cannot write into `/etc/sudoers.d/google_sudoers` (it also says that OS login is not installed which is weird as I've got the metadata enable-oslogin set to `TRUE` on the instance metadata). Full log of `google-accounts-deamon.service`

```
systemd[1]: Started Google Compute Engine Accounts Daemon.
groupadd[713]: group added to /etc/group: name=google-sudoers, GID=1000
groupadd[713]: new group: name=google-sudoers, GID=1000
google_accounts_daemon[698]: google-accounts: ERROR Could not write sudoers file. /etc/sudoers.d/google_sudoers. [Errno 2] No such file or directory: '/etc/sudoers.d/google_sudoers'
google-accounts[698]: ERROR Could not write sudoers file. /etc/sudoers.d/google_sudoers. [Errno 2] No such file or directory: '/etc/sudoers.d/google_sudoers'
google_accounts_daemon[698]: google-accounts: INFO Starting Google Accounts daemon.
google-accounts[698]: INFO Starting Google Accounts daemon.
google_accounts_daemon[698]: google-accounts: DEBUG Checking for changes to user accounts.
google_accounts_daemon[698]: google-accounts: WARNING OS Login not installed.
google-accounts[698]: WARNING OS Login not installed.
google_accounts_daemon[698]: google-accounts: DEBUG Checking for changes to user accounts.
google_accounts_daemon[698]: google-accounts: DEBUG Checking for changes to user accounts.
google_accounts_daemon[698]: google-accounts: DEBUG Checking for changes to user accounts.
google_accounts_daemon[698]: google-accounts: DEBUG Checking for changes to user accounts.
systemd[1]: Stopping Google Compute Engine Accounts Daemon...
systemd[1]: Stopped Google Compute Engine Accounts Daemon.
```

The `sshd` service outsputs with

```
Jun 19 14:26:19 dronium sshd[2680]: Connection from 213.208.157.38 port 55678 on 192.168.4.2 port 22
Jun 19 14:26:22 dronium sshd[2680]: Invalid user myrealemail_gmail_com from 213.208.157.38 port 55678
Jun 19 14:26:24 dronium sshd[2680]: error: PAM: Authentication failure for illegal user myrealemail_gmail_com from 213.208.157.38
Jun 19 14:26:24 dronium sshd[2680]: Failed keyboard-interactive/pam for invalid user myrealemail_gmail_com from 213.208.157.38 port 55678 ssh2
Jun 19 14:26:24 dronium sshd[2680]: Connection closed by invalid user myrealemail_gmail_com 213.208.157.38 port 55678 [preauth]
```

deployed using nixops
