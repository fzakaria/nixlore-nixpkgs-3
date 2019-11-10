From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Sun, 10 Nov 2019 19:27:05 +0000
Message-ID: <73077.c552225342@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-552225342
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The wierd thing that after running "xdg-open https://nixos.org" the version with preload starts to work until terminal is reopened and sometimes it works even after terminal is restarted and restores its original incorrect behaviour only after system restart

That's because `kbuildsycoca5` caches something in `~/.cache`. Instead of system restart you can restore incorrect behavior by running `rm ~/.cache/ksycoca5_en_*`.
