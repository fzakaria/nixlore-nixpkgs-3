From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Tue, 28 Jul 2015 10:49:04 +0000
Message-ID: <8299.c125553819@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-125553819
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `atk` and `libXScrnSaver` added to dependencies store works for me. I've also cut dependencies for those who would use Runtime. I would definitely use this but I'm wavering whether we should make it opt-out after all. For now I've made it opt-in as discussed with @jagajaga earlier but I don't mind further discussion.

@jagajaga : your opinion holds still, isn't it?

EDIT: I forgot to mention I thought of this as a good opportunity to move out our usage of `config` variables and deprecate them -- in my opinion, such flags should be used only if they affect a big group of packages (like `config.pulseaudio`).
