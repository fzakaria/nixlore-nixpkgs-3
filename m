From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create a networking.proxy option
Date: Mon, 24 Nov 2014 22:54:30 +0000
Message-ID: <5058.c64280474@nixpkgs.nixlore.dev>
In-Reply-To: <5058@nixpkgs.nixlore.dev>
References: <5058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5058#issuecomment-64280474
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

After following the multiple suggestions, here is the latest description for this PR:

Code:
- obsolete the `nix.proxy` option (an information message will appear when building with it).
- add the `networking.proxy.default` option which is the equivalent of the old `nix.proxy` (+ new `rsync_proxy` and `no_proxy` environment variables).
- add the export of the `rsync_proxy` environment variable
- open a default `no_proxy` environment variable 
- open `http-proxy`, `https-proxy`, `rsync-proxy`, `ftp-proxy` and `no-proxy` options
- when `networking.proxy.default` is filled, this automatically exports the `http_proxy`, `https_proxy`, `ftp_proxy`, `rsync_proxy` with this value. This also exports a minimalistic default `no_proxy` environment variables with `127.0.0.1,localhost`.
- when `networking.proxy.default` is filled and some other specific options (`http-proxy`, `https-proxy`, `rsync-proxy`, `ftp-proxy`, `no-proxy`) is declared, all those `*_proxy` variables are set with the `networking.proxy.default` value except for the one explicitely specified (which then are filled according to their respective options)
- when `networking.proxy.default` is empty, only specific proxy environment variable (according to their specific proxy option) will be exported
- if no proxy option is set, then no proxy environment variables is exported.
