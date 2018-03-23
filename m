From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Two users with shared home dir should not be allowed
Date: Fri, 23 Mar 2018 11:19:22 +0000
Message-ID: <37695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37695
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

Take an existing user, copy it, change the name, but leave the home directory to be the same with a non mutable users. 

This results in an update of the ownership of the file of the original user, which is an inconsistent state (the specification tells that both users should have the same home directory, which cannot be true, unless the file system would be such that shared ownership of files would be configured). Allowing two users to have the same home directory is very non-standard and if that would ever become a supported feature, it should require a flag. 

The current situation is just unsafe. Is this going to wipe out all my files if I now undo this mistake by changing the home directory of the most recently created user to `/home/nonexistingdir`? 

EDIT: It didn't delete all my files, but I also changed the ownership manually before running an update. 

Related: https://github.com/NixOS/nixpkgs/issues/24010

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37695
