From: "deluan" <deluan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: init at 0.23.1
Date: Fri, 19 Jun 2020 22:47:38 +0000
Message-ID: <88928.c646886765@nixpkgs.nixlore.dev>
In-Reply-To: <88928@nixpkgs.nixlore.dev>
References: <88928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88928#issuecomment-646886765
X-GitHub-Login: deluan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @aciceri, thanks for creating this! It is great to see contributions like this from the community!

I'm just chiming in to point you to the AUR package that also builds Navidrome from source:
https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=navidrome-git

Not sure how Nix packaging works but maybe you can do the same as in the AUR packaging: add a dependency to node/npm and call:
```
make setup
make buildall
```

If you need more help in building it from source, join the project's Discord and I can try to help you with this.

Another observation is that I don't see a dependency on `ffmpeg`. It is a runtime dependency required by Navidrome to work properly.

It would be great if we could automate publishing updates to this package as part of Navidrome's release pipeline (I've been releasing new versions every week). Is there any other project doing this?
