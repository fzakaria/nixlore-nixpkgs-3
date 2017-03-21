From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion after updating to 17.03
Date: Tue, 21 Mar 2017 16:14:18 +0000
Message-ID: <24170.c288131099@nixpkgs.nixlore.dev>
In-Reply-To: <24170@nixpkgs.nixlore.dev>
References: <24170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24170#issuecomment-288131099
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman Yes that is probably my fault. As far as I can see there is no good way to make this work as is, sorry :/. While `pkgs.platform` doesn't depend on anything else in `pkgs`, `pkgs` depends on `platform`, and Nix can't see through all the bootstrapping we do and fixed points we make to realize there actually is no cycle. 

The proper solution then is to move `top-level/platforms.nix` into the lib. In fact, a month-old branch of mine, https://github.com/Ericson2314/nixpkgs/tree/platform-normalization does exactly that, but then also some other cleanup which is WIP. Perhaps I should make the move first, and do the refactor on top.
