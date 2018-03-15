From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.xserver: fix defaults of X11
Date: Thu, 15 Mar 2018 16:35:24 +0000
Message-ID: <31268.c373440626@nixpkgs.nixlore.dev>
In-Reply-To: <31268@nixpkgs.nixlore.dev>
References: <31268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31268#issuecomment-373440626
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I'd be fine with just reverting all of this changeset. I stopped complaining last fall, when my config worked again, but I didn't think it was a good idea to artificially restrict allowed system configurations, and I don't think it's a good idea now.

@Ma27 what the point of adding these assertions again? Do you still think it's worth potentially breaking many users over this? Are you going to commit to maintaining this and responding to newly discovered breakage? If you have little time, that's fine (I think that's the case for most NixOS Contributors, myself included), but if you want to make changes in something so critical as the X config, you better make sure that your changes work for everybody. If you can't be bothered with this maintenance responsibility, you can very easily use a forked X module in your own config.

@rycee it seems to me, that you were the original sponsor of these changes. Are you willing to adopt maintainership for them?
