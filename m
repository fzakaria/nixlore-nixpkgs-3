From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3packages.stytra: init at 0.8.26
Date: Thu, 31 Oct 2019 17:24:06 +0000
Message-ID: <72353.c548482678@nixpkgs.nixlore.dev>
In-Reply-To: <72353@nixpkgs.nixlore.dev>
References: <72353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72353#issuecomment-548482678
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see you declaring the pyqtgraph package in the propagated build inputs....
> python packages should go into propagatedBuildInputs

It's there (via commonInputs). If pyqtgraph is only in propogatedBuildInputs, I get the error above. It goes away if I add to buildInputs, too, as is currently done in the code

Edit: for posterity, if I use `format = "wheel"` all hell breaks loose, but easy enough with setuptools
