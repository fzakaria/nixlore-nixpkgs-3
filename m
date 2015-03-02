From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: grsec-lock service fixes
Date: Mon, 02 Mar 2015 17:46:33 +0000
Message-ID: <6624.c76760814@nixpkgs.nixlore.dev>
In-Reply-To: <6624@nixpkgs.nixlore.dev>
References: <6624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6624#issuecomment-76760814
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman a typo, sorry. I originally used ConditionPathExists, but changed to IsReadWrite before submitting the PR and somehow lost the "Path" part.

I did a nixos-rebuild and systemctl restart grsec-lock before submitting, but there was no warning from systemd (systemctl cat grsec-lock confirms that the unit configuration it has loaded contains the typo) ...

Anyway, I've updated the PR sans the typo.
