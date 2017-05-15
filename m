From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dlopen RTLD_LAZY problem
Date: Mon, 15 May 2017 15:23:24 +0000
Message-ID: <25796.c301509246@nixpkgs.nixlore.dev>
In-Reply-To: <25796@nixpkgs.nixlore.dev>
References: <25796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25796#issuecomment-301509246
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default gcc hardening flags includes "bindnow" behavior with `-z now`.  Try exporting `hardeningDisable=bindnow` and recompiling the various bits and it should work as expected!

(confirmed locally)

[Here's where these flags are added in cc-wrapper](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/add-hardening.sh#L49)
