From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-wrapper broken by recent re-factoring
Date: Mon, 24 Feb 2014 17:05:46 +0000
Message-ID: <1826.c35908922@nixpkgs.nixlore.dev>
In-Reply-To: <1826@nixpkgs.nixlore.dev>
References: <1826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1826#issuecomment-35908922
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does `py.test` even end up as runtime dependency?

```
$ nix-store -qR --graph /nix/store/r2lik2ks4i6c5cgwsmm51gal7s7w0lab-python2.7-logilab-common-0.58.2|grep pytest
"/nix/store/gxhlisz04ak45jbl3ra0lm184w33jzg7-python2.7-pytest-2.5.1" -> "/nix/store/r2lik2ks4i6c5cgwsmm51gal7s7w0lab-python2.7-logilab-common-0.58.2" [color = "red"];
"/nix/store/gxhlisz04ak45jbl3ra0lm184w33jzg7-python2.7-pytest-2.5.1" [label = "python2.7-pytest-2.5.1", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/by0cd72yxigznnvijzm29i5d5p1a9bbn-python-recursive-pth-loader-1.0" -> "/nix/store/gxhlisz04ak45jbl3ra0lm184w33jzg7-python2.7-pytest-2.5.1" [color = "red"];
"/nix/store/h02r70360p2nf0g9vic3yrf2jddl6kxd-python2.7-setuptools-2.1" -> "/nix/store/gxhlisz04ak45jbl3ra0lm184w33jzg7-python2.7-pytest-2.5.1" [color = "green"];
"/nix/store/l2vgk83kszn5qhj0y63l3w0c9m2mzrhk-python-2.7.6" -> "/nix/store/gxhlisz04ak45jbl3ra0lm184w33jzg7-python2.7-pytest-2.5.1" [color = "blue"];
"/nix/store/n70giww9pxnmxm8rl7ws8i599nrzb11g-python2.7-py-1.4.19" -> "/nix/store/gxhlisz04ak45jbl3ra0lm184w33jzg7-python2.7-pytest-2.5.1" [color = "magenta"];
"/nix/store/qw7vn33jcv1yfsfdw19ic5r2jlqk68w3-bash-4.2-p45" -> "/nix/store/gxhlisz04ak45jbl3ra0lm184w33jzg7-python2.7-pytest-2.5.1" [color = "burlywood"];
```
