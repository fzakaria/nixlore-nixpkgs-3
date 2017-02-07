From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: set r-x group permissions on /var/log/journal
Date: Tue, 07 Feb 2017 13:37:42 +0000
Message-ID: <22503.c278001573@nixpkgs.nixlore.dev>
In-Reply-To: <22503@nixpkgs.nixlore.dev>
References: <22503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22503#issuecomment-278001573
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I think my problem is not related to the issue you mentionned. Even once `systemd-tmpfiles` has been executed, I still have the issue.

The problem comes from ACLs. `getfacl /var/log/journal` shows that the ACL for `group` is empty. Do you confirm this behavior?

In the folliowing I jsut provide some elements but I don't know yet from where comes the problem (our side or systemd side)!
```
more /etc/tmpfiles.d/* | grep "/var/log/journal " | cat -n
     1	z /var/log/journal 2755 root systemd-journal - -
     2	a+ /var/log/journal    - - - - d:group:adm:r-x,d:group:wheel:r-x
     3	a+ /var/log/journal    - - - - group:adm:r-x,group:wheel:r-x
```
It seems to me line `1` is executed after lines `2` and `3`. In this case, the ACL for `group` is inherited from `chmod` permissions...
