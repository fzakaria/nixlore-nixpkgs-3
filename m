From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] iproute: copy files in /etc
Date: Fri, 08 Jun 2018 03:36:56 +0000
Message-ID: <39536.c395636317@nixpkgs.nixlore.dev>
In-Reply-To: <39536@nixpkgs.nixlore.dev>
References: <39536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39536#issuecomment-395636317
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds better, I don't think we need to have a configurable path. But I think this should be done by nixos so the module may still make sense. While I am just interested in rt_tables the other files in etc/iproute2/ should be copied too.
Is there a way to do this
```
environment.etc."iproute2/rt_tables" = {
  text = (lib.fileContents "${pkgs.iproute}/etc/iproute2/rt_tables") + '' any extras '';
  mode = "0644";
};
```
but for the whole `${pkgs.iproute}/etc/iproute2` folder ?
