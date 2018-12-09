From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Sun, 09 Dec 2018 07:36:12 +0000
Message-ID: <48637.c445517254@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-445517254
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding issue 3.: I'm able to connect to a unprotected Wifi (Freifunk), but not to one with password. Wired connection works.

Regarding 5.: The keyring is the place the credentials are saved, so creating a default keyring when no keyring exists is ok and setting a password for it will secure the credentials. (Maybe UX would be better when user login is used, but that is something only upstream can implement)

Regarding 8.: I get this error when clicking on +:

![screenshot from 2018-12-09 08 19 07](https://user-images.githubusercontent.com/91113/49694489-60ed7200-fb8b-11e8-909a-6c692594f3c8.png)

CUPS probably has to be enabled. Maybe do that by default?

Regarding 9.: Could `lib.mkDefault` or some Nix magic to combine both settings be used to fix this?
