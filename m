From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Wed, 13 Feb 2019 20:33:09 +0000
Message-ID: <55422.c463357390@nixpkgs.nixlore.dev>
In-Reply-To: <55422@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#issuecomment-463357390
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is an expression which contains `jsoncpp-config.cmake`:
```nix
jsoncpp.overrideAttrs(old: {
  cmakeFlags= (old.cmakeFlags or []) ++ ["-DJSONCPP_WITH_CMAKE_PACKAGE=ON"];
})
```
This change seems benign enough to me that you can change it globally in  pkgs/development/libraries/jsoncpp/default.nix instead of overriding it only for ethminer.
