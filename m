From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] isso: module & init at 0.9.10 WIP
Date: Sun, 17 Jul 2016 11:55:15 +0000
Message-ID: <13587.c233178421@nixpkgs.nixlore.dev>
In-Reply-To: <13587@nixpkgs.nixlore.dev>
References: <13587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13587#issuecomment-233178421
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak Does [this](https://gist.github.com/Profpatsch/e27373dfe346dc4e59838860ba3982f8) work when you put it into a container, like so:

```
containers.isso.config = ./isso-test.nix;
```

and then start it like

```
sudo systemctl restart container@isso
sudo journalctl -M isso
```
