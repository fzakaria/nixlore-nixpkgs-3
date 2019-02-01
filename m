From: "jeschmidt" <jeschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation incorrect for services.dovecot2.createMailUser
Date: Fri, 01 Feb 2019 20:31:29 +0000
Message-ID: <55059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55059
X-GitHub-Login: jeschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Documentation incorrect for services.dovecot2.createMailUser

## Technical details
Currently in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/mail/dovecot.nix
    createMailUser = mkOption {
      type = types.bool;
      default = true;
      description = ''Whether to automatically create the user
        given in <option>services.dovecot.user</option> and the group
        given in <option>services.dovecot.group</option>.'';
    };

But if you examine the code, the createMailUser actually controls whether the user/group specified in services.dovecot2.mailUser and services.dovecot2.mailGroup are created.  So the documentation just needs a very slight tweak.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55059
