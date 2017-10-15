From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default group for "normal" user
Date: Sun, 15 Oct 2017 00:21:30 +0000
Message-ID: <30427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30427
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When creating a new user like this:

```
users.extraUsers.myUser = {
  isNormalUser = true;
};
```

the user `myUser` will have the generic group `users`.

This deviates from the default of most distros and the default of `useradd`:

```
-g, --gidGROUP
   The group name or number of the user's initial login group. The group name must
   exist. A group number must refer to an already existing group.

   If not specified, the behavior of useradd will depend on the USERGROUPS_ENAB
   variable in /etc/login.defs. If this variable is set to yes (or -U/--user-group
   is specified on the command line), a group will be created for the user, with
   the same name as her loginname. If the variable is set to no (or
   -N/--no-user-group is specified on the command line), useradd will set the
   primary group of the new user to the value specified by the GROUP variable in
   /etc/default/useradd, or 100 by default.
```

which can be implemented in nix like this:

```
users.extraGroups.myUser.gid = 1000;
users.extraUsers.myUser = {
  isNormalUser = true;
  uid = 1000;
};
```

Why does nixos handle this differently? I found this surprising.

One of the consequences of this is that by default all users can read everybodys
files.

### Steps to reproduce

Create a new user, observe that his group is "users".

## Technical details

* System: 17.09.1535.1fdca25ee8 (Hummingbird)
* Nix version: 1.11.15
* Nixpkgs version: 17.09.1535.1fdca25ee8
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30427
