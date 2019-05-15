From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add defaults option
Date: Wed, 15 May 2019 22:11:33 +0000
Message-ID: <49506.c492842593@nixpkgs.nixlore.dev>
In-Reply-To: <49506@nixpkgs.nixlore.dev>
References: <49506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49506#issuecomment-492842593
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking for a way to achieve the effect of #30333 for my system, it turned out there is no way to enumerate all PAM services without depending on config (and thus causing infinite recursion), making it impossible to append all their configuration files with desired changes.

Trying to replicate it in each pam module doesn't look like it be possible without evaluating the config in a separate instance.
