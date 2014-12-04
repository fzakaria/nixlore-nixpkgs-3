From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysql.initialScript appears to be broken
Date: Thu, 04 Dec 2014 20:19:28 +0000
Message-ID: <5227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5227
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My configuration.nix contains (next to all other kind of valid mysql configuration which allows one to login to mysql (I selected the 55 variant) as root):

```
 services.mysql.initialScript = "/home/demo/a.sql";
```

/home/demo/a.sql contains:
CREATE USER 'your_zm_user'@'localhost' IDENTIFIED BY 'your_zm_password_from_above';

Running mysql as root and then doing 

```
select User from mysql.user;
```

does not show your_zm_user as being a user. Expected result is that it is.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5227
