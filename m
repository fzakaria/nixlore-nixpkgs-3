From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python gtk can't find icons
Date: Tue, 04 Jun 2019 13:17:23 +0000
Message-ID: <62140.c498667380@nixpkgs.nixlore.dev>
In-Reply-To: <62140@nixpkgs.nixlore.dev>
References: <62140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62140#issuecomment-498667380
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably. Though I'm a bit uncertain why it should be necessary. Apparently `XDG_ICON_DIRS` is just used by `wrapGAppsHook` to add extra directories to `XDG_DATA_DIRS` (it's not a standard xdg variable). So I don't see how that would've helped in your case actually :confused: 
https://github.com/NixOS/nixpkgs/blob/d1cd9ff16c30567565c17992285e49b75b754bf1/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh#L21-L23

`hicolor-icon-theme` itself contains a skeleton directory tree, which I'm guessing is what actually helped you out. Perhaps some qt package should propagate hicolor-icon-theme, though I'm honestly not sure.
