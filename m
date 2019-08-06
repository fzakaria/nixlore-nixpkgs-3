From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Very slow evaluation and huge RAM usage with many nixos-containers
Date: Tue, 06 Aug 2019 15:55:10 +0000
Message-ID: <65690.c518731577@nixpkgs.nixlore.dev>
In-Reply-To: <65690@nixpkgs.nixlore.dev>
References: <65690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65690#issuecomment-518731577
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

target = {
  autoStart = true;
  config = {
    imports = [ targetConfig ];
    nixpkgs.pkgs = lib.mkForce pkgs;
  };
