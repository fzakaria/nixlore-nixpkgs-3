From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no xfburn on nixos 1909 (marked as broken)
Date: Wed, 06 Nov 2019 23:43:08 +0000
Message-ID: <72924.c550552002@nixpkgs.nixlore.dev>
In-Reply-To: <72924@nixpkgs.nixlore.dev>
References: <72924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72924#issuecomment-550552002
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is the a way to define new xfce package without having it inside nixpkgs?

this worked in the end:

environment.systemPackages = [
  (pkgs.xfce4-14.callPackage ./xfburn {})
];
