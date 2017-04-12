From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pinentry_mac: use xcbuild
Date: Wed, 12 Apr 2017 12:40:24 +0000
Message-ID: <24838.c293563501@nixpkgs.nixlore.dev>
In-Reply-To: <24838@nixpkgs.nixlore.dev>
References: <24838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24838#issuecomment-293563501
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Microsoft has tool inside of WinObjC called xib2nib. I've moved it to a separate repo and got it running on *nix systems. Then I made a bash wrapper that fakes ibtool options and passes them to xib2nib. That means there are some parts of ibtool that it doesn't actually implement. In addition xib2nib has spotty support for some nib files especially older ones (like in pinentry_mac). So after some modifications pinentry_mac is able to work with it.
