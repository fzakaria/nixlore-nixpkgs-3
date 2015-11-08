From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect Home Directory Permissions
Date: Sun, 08 Nov 2015 15:48:50 +0000
Message-ID: <10888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10888
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I declare a user such as:

```
    users.users = {
      username = {
        home = "/home/foo/username";
        isNormalUser = true;
        };
    };
```

The directory, `/home/foo`, gets created with permissions 0700 and owned by root.  This unfortunately means that user, username, is unable to access their home directory.  

I've tracked the problem here:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/update-users-groups.pl#L179

I'm not sure what the best way to fix this little snippet of perl is but I'm willing to give it a shot.  Is it a crazy idea to split the path and create it in two parts with the differing permissions?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10888
