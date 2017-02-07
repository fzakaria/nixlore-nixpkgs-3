From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: set r-x group permissions on /var/log/journal
Date: Tue, 07 Feb 2017 13:41:59 +0000
Message-ID: <22503.c278002644@nixpkgs.nixlore.dev>
In-Reply-To: <22503@nixpkgs.nixlore.dev>
References: <22503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22503#issuecomment-278002644
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My ACL seems to be correct:
```
 ~  getfacl /var/log/journal 
getfacl: Removing leading '/' from absolute path names
# file: var/log/journal
# owner: root
# group: systemd-journal
# flags: -s-
user::rwx
group::r-x
group:wheel:r-x
group:adm:r-x
mask::r-x
other::r-x
default:user::rwx
default:group::r-x
default:group:wheel:r-x
default:group:adm:r-x
default:mask::r-x
default:other::r-x
```

So `systemd-tmpfiles` failed to set ACL for you for some reason. Anyway, if even after rerun of  `systemd-tmpfiles` you see no change it seems that the issue is unrelated.
