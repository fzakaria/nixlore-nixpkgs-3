From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells: Avoid overriding the environment for other child shells
Date: Wed, 15 Aug 2018 12:12:24 +0000
Message-ID: <44720.c413179403@nixpkgs.nixlore.dev>
In-Reply-To: <44720@nixpkgs.nixlore.dev>
References: <44720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44720#issuecomment-413179403
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, it would be good to have grepability and easy access to source the common environment again.

`/etc/environment` is commonly used by systemd/pam and should be a simple list of `VAR=VALUE` without export or any expansion. So a more unique name, eg. `/etc/common-environment`, should be used. (Though moving to `/etc/environment` in the future is probably wanted).
