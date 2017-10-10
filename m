From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Tue, 10 Oct 2017 22:58:40 +0000
Message-ID: <30284.c335632421@nixpkgs.nixlore.dev>
In-Reply-To: <30284@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#issuecomment-335632421
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch Not sure if this is something you still care about (you're probably using `direnv` for your `nix-shell` needs by now), but this does fix using Fish inside a `nix-shell` environment on non-NixOS.

Here is how it looks without using any module system (no nix-darwin):

https://user-images.githubusercontent.com/3180910/31414583-7c5062f2-add3-11e7-8999-d46024bba4c0.png

And here's how it looks when nix-darwin *is* in use (when that set-environment.sh script is exposed)

![screen shot 2017-10-10 at 3 56 26 pm](https://user-images.githubusercontent.com/3180910/31414614-a2bb8b6a-add3-11e7-869b-d58a33492cc2.png)

And again, this requires no configuration. Just install Fish from Nixpkgs after this is merged and you get this behavior for free, whether you're on macOS, GNU+Linux, NixOS, or using nix-darwin.
