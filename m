From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm : QtQuick is not installed
Date: Wed, 13 Jan 2016 14:39:38 +0000
Message-ID: <12132.c171310838@nixpkgs.nixlore.dev>
In-Reply-To: <12132@nixpkgs.nixlore.dev>
References: <12132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12132#issuecomment-171310838
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heydojo `qtbase` provides Qt Network. We could try adding it to `propagatedBuildInputs` [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/display-managers/sddm/default.nix#L31), but it's already in `buildInputs` and I don't think it provides any _runtime_ dependencies.
