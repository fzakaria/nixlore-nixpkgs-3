From: "jarry9" <jarry9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New user on Ubuntu can not use nix-env commands
Date: Thu, 06 Jul 2017 17:48:01 +0000
Message-ID: <27184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27184
X-GitHub-Login: jarry9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I installed nix on my Ubuntu 16.04 by this commands:

bash <(curl https://nixos.org/nix/install)
source ~/.nix-profile/etc/profile.d/nix.sh

I installed packages with "nix-env -i vlc" command. I did not use any other commands about nix because I did not needed.

Everything until now was OK. But now I created a new Ubuntu user called "test1".  I logged in with test1, But after this command I get a warning:

cd /nix/var/nix/profiles/default/bin
./nix-env -qaP

error: Nix database directory ‘/nix/var/nix/db’ is not writable: Permission denied

And If I run the command as sudo, I get:

warning: the group ‘nixbld’ specified in ‘build-users-group’ does not exist
error: getting information about ‘/home/test1/.nix-defexpr’: No such file or directory

I will remove the old user if the test1 user will work. I check the "/nix" directory, the directory is owned by the old user.

Thank you

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27184
