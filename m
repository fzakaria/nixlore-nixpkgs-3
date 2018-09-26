From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DEs probably shouldn't link `/share`
Date: Wed, 26 Sep 2018 19:33:11 +0000
Message-ID: <47173.c424841934@nixpkgs.nixlore.dev>
In-Reply-To: <47173@nixpkgs.nixlore.dev>
References: <47173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47173#issuecomment-424841934
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think packages should only link paths if they expect contributions from other packages at runtime, otherwise they shouldn't. It would probably help to make the description of `pathsToLink` to be a bit more prescriptive about what you should and shouldn't link.

> should we move environment.pathsToLink = [ "/share" ]; to the modules

We should be moving `environment.pathsToLink = [ "/share/my/specific/subfolder" ];` to the modules where possible, yes.

We should probably have a more general `AppStream` module than just `metainfo`, there is also stuff that goes in `app-info` and some other places.

I think we also want a gtk module, and maybe something for gsettings-schemas?
