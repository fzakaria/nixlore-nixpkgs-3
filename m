From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing network-manager.service systemd unit
Date: Sat, 21 May 2016 09:11:53 +0000
Message-ID: <15552.c220767536@nixpkgs.nixlore.dev>
In-Reply-To: <15552@nixpkgs.nixlore.dev>
References: <15552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15552#issuecomment-220767536
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg: Thanks for the hint! I tried your patch and found that it doesn't (directly) work because cfg.packages is a list. The cfg.packages list is used multiple places in the nixos module. So the question is whether to modify the list directly, by appending .out to each element, or something else. I don't know whether it's safe to assume that all packages in cfg.packages have their "useful" output in .out...

@philandstuff: Good to know. The question is, what about all of networkmanager's plugins? Should we add .out to all cfg.packages?
