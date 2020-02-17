From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: minor fixes
Date: Mon, 17 Feb 2020 11:33:51 +0000
Message-ID: <79736.c586951480@nixpkgs.nixlore.dev>
In-Reply-To: <79736@nixpkgs.nixlore.dev>
References: <79736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79736#issuecomment-586951480
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it is possible to leave configuration file, so inspection of a problem is easier?

Good idea :+1: . However I wouldn't keep the full data directory. We could either print the configs to stderr (which might be harmful though if the config is rather long) or move it to a temporary file and print the path to it in the error message if the initial setup fails.

Regarding your issue: in case you haven't found it yourself, `--config` doesn't need the brackets at the beginning and end :)
