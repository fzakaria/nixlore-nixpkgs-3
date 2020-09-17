From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup (occ): nextcloud is not installed
Date: Thu, 17 Sep 2020 15:45:14 +0000
Message-ID: <48045.c694323046@nixpkgs.nixlore.dev>
In-Reply-To: <48045@nixpkgs.nixlore.dev>
References: <48045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48045#issuecomment-694323046
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people that has the same issue, it also occurs to me, and I saw today on irc that I'm not alone. I guess in my case it was because the first time install failed due to bad permission of password files. So the home folder of nextcloud was in an inconsistent state, and I needed to first put back the good permission on the file, and then clean it/reinstall using:

    # rm -rf /var/lib/nextcloud ## maybe removing config.php alone is enough
    # nixos-rebuild switch

However, I think that it would be nice to make that clearer for the users. Indeed, as soon as we need to create a password file with permission `nextcloud:nginx`, I don't see how we can make it work on a first install since user nextcloud does not even exist, so I guess that most people will have that issue.

Do you think it's possible to automatically clean this folder if the install never got to the end? Or maybe simpler, to check using another method if nextcloud is installed, for example by creating a file `${cfg.home}/install_successful` if the script goes to its end once, and replacing the test `if [[ ! -e ${cfg.home}/config/config.php ]]; then ` with `f [[ ! -e ${cfg.home}/install_successful ]]; then `?
