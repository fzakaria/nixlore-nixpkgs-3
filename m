From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxslt: fixed crossDrv, where no python is available
Date: Sun, 04 Dec 2016 15:05:07 +0000
Message-ID: <20899.c264708955@nixpkgs.nixlore.dev>
In-Reply-To: <20899@nixpkgs.nixlore.dev>
References: <20899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20899#issuecomment-264708955
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting evaluation errors on `libxml2.py` because the `.py` isn't available without `pythonSupport` in that derivation. I thought this error occurred as soon as the package function was called ( `import <nixpkgs> { crossSystem = aCrossSystemAttrSet; }`), but I may be mistaken.
