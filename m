From: "bobot" <bobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 18 -> 19 and update why3
Date: Thu, 20 Jun 2019 20:43:34 +0000
Message-ID: <63494.c504175790@nixpkgs.nixlore.dev>
In-Reply-To: <63494@nixpkgs.nixlore.dev>
References: <63494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63494#issuecomment-504175790
X-GitHub-Login: bobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Right, but how do we get those hardcoded paths into the config file?

I would have put them directly in the why3-config binary (src/driver/autodetection.ml), but I forgot that why3 is just a dependency of the second package.

Another possibility than `--extra-config` could be just to wrap `why3-config` with adding to the $PATH the hardcoded `bin` directory of each provers. The user still need to run `why3 config --detect` as usual, but nothing else fancy. 


(NB: if you have ideas how why3 could be modified to help you, don't hesitate to describe the ways)
