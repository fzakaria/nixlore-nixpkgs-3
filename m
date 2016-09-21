From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ruby gem home
Date: Wed, 21 Sep 2016 18:34:36 +0000
Message-ID: <18792.c248702267@nixpkgs.nixlore.dev>
In-Reply-To: <18792@nixpkgs.nixlore.dev>
References: <18792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18792#issuecomment-248702267
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, bundle install is working as expected now.

I found another issue where the `~/.gem/ruby/2.3.0/bin` shebangs are pointing to the absolute `/nix/store` path of the ruby installation. So if ruby is updated those will still point to the old version that was activated at the time of the ruby install.
