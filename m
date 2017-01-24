From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Protect users when disabling users.mutableUsers
Date: Tue, 24 Jan 2017 05:00:21 +0000
Message-ID: <22082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22082
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled upon the reality that turning off `users.mutableUsers` will only use passwords as they are defined in `users.users.<user>.password*` fields. If passwords are not set, then the user is not given a password and cannot login via password. Unfortunately in my case I did this and lost access to my computer. I had to use a bootable drive to add an SSH key to the root user so I could regain access. (Thanks @cleverca22!)

Two things could have helped in this case:

  1. The docs in the *manual* do not mention how passwords are handled when `users.mutableUsers = false`. I made the mistake in believing that passwords would remain mutable, which I think is not too idiotic a conclusion because of how the manual is worded.
  2. We could add an assert that when `mutableUsers = false`, each normal user *must* have either a password or an SSH key. If neither is given, then it truly makes little sense to have the user at all, or at least have them be a normal user.

@grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22082
