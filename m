From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Wed, 11 Oct 2017 02:25:08 +0000
Message-ID: <30284.c335662498@nixpkgs.nixlore.dev>
In-Reply-To: <30284@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#issuecomment-335662498
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yurriq and I are working through the issues he faced when testing, and it looks like there were a few misconfigurations (of Nix itself, making sure checkouts were on the right paths and that his `darwin-configuration.nix` was in the right place, and so on). We're still making sure that this will work for him, though. :-)

In the meantime, I've had a chance to do a test on a macOS machine with a brand new Nix install (multi-user) and no nix-darwin. After installing Nix and using it to install this version of Fish (just a checkout and then `nix-env -f . -iA fish`), I disabled the Nix configuration for bash (just in case) and started a new session, then launched Fish. Everything is looking peachy! Check it out:

![screen shot 2017-10-10 at 7 19 20 pm](https://user-images.githubusercontent.com/3180910/31419393-83cfd158-adf0-11e7-80ca-e471cd3590aa.png)
