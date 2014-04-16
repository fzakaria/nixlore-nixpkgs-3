From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide better defaults for packages with plugins or useful hints
Date: Wed, 16 Apr 2014 16:56:38 +0000
Message-ID: <2021.c40623827@nixpkgs.nixlore.dev>
In-Reply-To: <2021@nixpkgs.nixlore.dev>
References: <2021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2021#issuecomment-40623827
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303 How do they work now? No need to build every package flavour with every library flavour. Every package flavour has exactly one dependency on the library of particular flavour (that is, in the worst case each package flavour will pull one flavour of a library, and this flavour of a library will, probably, pull some other library but again just one flavour).
If you are using a custom flavour of the package, you build it yourself; if it pulls a custom flavour of a library, you build it yourself.

That's exactly what's happening right now.
