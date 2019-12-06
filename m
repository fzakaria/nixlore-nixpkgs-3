From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: polkit prompt shows multiple users
Date: Fri, 06 Dec 2019 01:50:30 +0000
Message-ID: <75075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75075
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 19.09, when you `pkexec` on NixOS with default settings and your user being part of unix group `wheel`, you get a prompt whether you want to get admin capabilities via your user or the `root` user.

This is somewhat inconvenient, because you always have to choose the user by clicking on it (or pressing a number key in the terminal); on other systems like Ubuntu, it somehow figures out that these two are identical and prompts immediately for the password.

In
https://github.com/NixOS/nixpkgs/blob/a7aa5dbb194edff49f045882225b7568737611dd/nixos/modules/security/polkit.nix#L45

we have both `[ "unix-user:0" "unix-group:wheel" ]` as the default.

Setting it to `[ "unix-group:wheel" ]` only generates only 1 prompt.

What is the first one good for, should we just remove it from the default, given that adding users to the `wheel` is the default way of "making them admins"?

Or do we somehow want to depart from the unix group approach of making people admins?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75075
