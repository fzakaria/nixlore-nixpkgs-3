From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: init at 2.32
Date: Tue, 20 Feb 2018 12:30:08 +0000
Message-ID: <34687.c366962752@nixpkgs.nixlore.dev>
In-Reply-To: <34687@nixpkgs.nixlore.dev>
References: <34687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34687#issuecomment-366962752
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a) Fair enough. I didn't know buildPython{Package,Application} was compatible with packages that didn't use distutils/setuptools. Good to know!

b,c) Fair enough. Personally I prefer wrapping over patching since it doesn't need to be maintained when the underlying package changes.

d) Good catch. Didn't think about that since I don't use libinput-gestures to manage my workspaces.

e) Nice, though we probably want to add a way to override the default config file. Maybe an argument?

f) xdotool is used for the default backwards/forwards gestures, and is the primary way that I use libinput-gestures.

I guess d and f mean that it makes more sense to let the user add more tools to the path themselves (another argument?), than to hardcode a few blessed utilities into the package.
