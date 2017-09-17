From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZHF for darwin 17.09
Date: Sun, 17 Sep 2017 19:27:02 +0000
Message-ID: <29221.c330076901@nixpkgs.nixlore.dev>
In-Reply-To: <29221@nixpkgs.nixlore.dev>
References: <29221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29221#issuecomment-330076901
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How should we handle packages like iterm2 that require Xcode?

I'd say for now just mark them as broken. They're isn't much we can do without some of the proprietary build tools provided by Xcode on Hydra. At some point, I think we should think about wrapping a few Xcode tools that don't have open source alternatives (ibtool) so that we can really start supporting Xcode projects. Of course, we should make sure they are only build-time inputs so that we don't end up copying them to other machines.
