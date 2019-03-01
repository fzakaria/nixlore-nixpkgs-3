From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network manager on KDE: can't configure network
Date: Fri, 01 Mar 2019 14:23:52 +0000
Message-ID: <56410.c468680989@nixpkgs.nixlore.dev>
In-Reply-To: <56410@nixpkgs.nixlore.dev>
References: <56410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56410#issuecomment-468680989
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some search I found an explicit error running `sudo journalctl -f`:

    Impossible de trouver le module « kcm_networkmanagement.desktop » Veuillez saisir « kcmshell5 --list » pour obtenir la liste de tous les modules.

which translates into

    Could not find the module « kcm_networkmanagement.desktop » Please type « kcmshell5 --list » to get the full list of modules.

After running `kbuildsycoca5 ` (both in root and user), I can see that this appears in the list when I run `kcmshell5 --list`:

    kcm_networkmanagement      - Modifier vos connexions réseau

However, I still have the error even after logout/login...
