From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Sun, 09 Mar 2025 09:01:38 +0000
Message-ID: <81418.c2708746272@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-2708746272
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also I should think there should a package that packages all of the tools you see on kaliLinux and call it `pkgs.kaliTools` since it would be easier to install these tools at once and not have huge lists of `buildInputs` and `nativeBuildInputs` like you can see with https://github.com/fabaff/nix-security-box/. but my only problem is the amount of maintenance. One solution could be a huge json file with an array that is fetched from an update script with all the tools like `["bluelog", "smap"]` but that script would have to check if that package is in nixpkgs first before adding it to a json file which could cause nixpkgs update bot issues.
