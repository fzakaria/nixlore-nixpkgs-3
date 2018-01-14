From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Predictable interface names are gone on unstable
Date: Sun, 14 Jan 2018 15:11:21 +0000
Message-ID: <33738.c357518212@nixpkgs.nixlore.dev>
In-Reply-To: <33738@nixpkgs.nixlore.dev>
References: <33738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33738#issuecomment-357518212
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here, on `nixpkgs-unstable` from a few days ago. The `80-net-setup-link.rules` is present as expected, but I still have `eth0` and the like. If it helps anyone, here are the contents of that file for me:
```
SUBSYSTEM!="net", GOTO="net_setup_link_end"
IMPORT{builtin}="path_id"
ACTION!="add", GOTO="net_setup_link_end"
IMPORT{builtin}="net_setup_link"
NAME=="", ENV{ID_NET_NAME}!="", NAME="$env{ID_NET_NAME}"
LABEL="net_setup_link_end"
```
