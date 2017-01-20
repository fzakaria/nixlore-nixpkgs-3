From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user-units can't be easily enabled/disabled per user
Date: Fri, 20 Jan 2017 19:08:54 +0000
Message-ID: <21460.c274153654@nixpkgs.nixlore.dev>
In-Reply-To: <21460@nixpkgs.nixlore.dev>
References: <21460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21460#issuecomment-274153654
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, for the record: users can do the install "by hand" with:

    mkdir -p ~/.config/systemd/user/default.target.wants
    ln -s /etc/systemd/user/<unit name> ~/.config/systemd/user/default.target.wants/

which is all that 'systemctl --user enable' is really doing under the hood.
