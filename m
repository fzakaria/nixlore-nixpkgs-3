From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: better error when multiple gemspecs found
Date: Thu, 05 Apr 2018 17:51:07 +0000
Message-ID: <38473.c379021237@nixpkgs.nixlore.dev>
In-Reply-To: <38473@nixpkgs.nixlore.dev>
References: <38473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38473#issuecomment-379021237
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it turns out that the `keyring` gem has [custom code to install dependencies](https://github.com/jheiss/keyring/blob/master/ext/mkrf_conf.rb) when it is installed, even if the dependency already exists in the environment, and even if `--ignore-dependencies` was passed to `gem install`.
