From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio-nacl: new package
Date: Wed, 04 Nov 2015 20:12:10 +0000
Message-ID: <10823.c153849368@nixpkgs.nixlore.dev>
In-Reply-To: <10823@nixpkgs.nixlore.dev>
References: <10823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10823#issuecomment-153849368
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mogorman: If you install a block into your profile (nix-env -i [...]) you can use the GRC_BLOCKS_PATH environment variable to make it available to gnuradio companion.

I have this in my configuration.nix:

```
  environment.profileRelativeEnvVars = {
    GRC_BLOCKS_PATH = [ "/share/gnuradio/grc/blocks" ];
  };
```
