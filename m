From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modernize nixos-generate-config
Date: Sat, 08 Mar 2014 19:11:58 +0000
Message-ID: <1900.c37106663@nixpkgs.nixlore.dev>
In-Reply-To: <1900@nixpkgs.nixlore.dev>
References: <1900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1900#issuecomment-37106663
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think "networkmanager" itself is useless for wireless unless supplemented with "networkmanagerapplet". AFAIK, it's impossible to _create_ wifi connections with nmcli(!), so we we'd need the applet at least for initial wifi setup.

Typo in extraGroups line: networkmangager -> networkmanager

The example defines a "guest" user that is in the "wheel" group. I'd remove "wheel" since it seems inappropriate for a guest to have such privileges.

Otherwise, +1.
