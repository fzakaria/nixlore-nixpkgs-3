From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 19.09 upgrade may change network interface naming
Date: Sun, 13 Oct 2019 21:48:40 +0000
Message-ID: <71086.c541463055@nixpkgs.nixlore.dev>
In-Reply-To: <71086@nixpkgs.nixlore.dev>
References: <71086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71086#issuecomment-541463055
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with the procedure outlined above is, that only it works [since systemd 240](https://github.com/systemd/systemd/commit/f7e81fd96fdfe0ac6dcdb72de43f7cb4720e363a), meaning you'd first have to upgrade systemd from 239 in order to see if interface names change and in turn meaning you'd have to upgrade to NixOS 19.09 using `nixos-rebuild switch` which is not the best idea for distro upgrades (@vcunat [agrees](https://github.com/NixOS/nixpkgs/issues/71082#issuecomment-541416690)). I'm not sure what the solution here is.
