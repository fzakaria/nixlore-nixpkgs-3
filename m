From: "ianfarmer" <ianfarmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce4 logout not working
Date: Mon, 13 Jun 2016 04:40:57 +0000
Message-ID: <15474.c225488031@nixpkgs.nixlore.dev>
In-Reply-To: <15474@nixpkgs.nixlore.dev>
References: <15474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15474#issuecomment-225488031
X-GitHub-Login: ianfarmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like adding:

propagatedBuildInputs = [ xorg.libICE xorg.libSM ];

in libxfce4ui.nix fixes it. These two build dependencies must have somehow been propagated from somewhere else before.
