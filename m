From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 12:32:21 +0000
Message-ID: <83896.c607221522@nixpkgs.nixlore.dev>
In-Reply-To: <83896@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#issuecomment-607221522
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My only remaining comment is that I wonder if it becomes confusing (or overly verbose) to have `php.packages.exts`, especially for people newer to nixpkgs. Currently in my mind I wonder if `php.packages` and `php.extensions` (or `php.pkgs` and `php.exts`) is less confusing, but of course that would potentially end up making `buildEnv` more verbose. To alleviate that maybe we could have `buildEnv` operate on `php` instead of `pp`, like `php.buildEnv { exts = with p; [ pkgs.imagick exts.opcache ]; }`... but maybe I'm just rambling at this point and this doesn't make any sense... feel free to disregard :smile:
