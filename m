From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aioesphomeapi: 2.0.1 -> 2.2.0
Date: Mon, 16 Sep 2019 09:51:51 +0000
Message-ID: <68848.c531710674@nixpkgs.nixlore.dev>
In-Reply-To: <68848@nixpkgs.nixlore.dev>
References: <68848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68848#issuecomment-531710674
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is marked as broken based on the protobuf version, so it doesn't want to build in isolation, but `nix-build -E 'with import ./. {}; home-assistant.override {extraComponents = ["esphome"];}'` seems to work.
