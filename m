From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocketchat-2.10.5: initial commit
Date: Fri, 27 Apr 2018 19:16:29 +0000
Message-ID: <39604.c385068155@nixpkgs.nixlore.dev>
In-Reply-To: <39604@nixpkgs.nixlore.dev>
References: <39604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39604#issuecomment-385068155
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thought of building an electron app from source on Nix makes my stomach turn.

I think it's perfectly fine to keep the package name. Then whoever creates a server package can just call it something like rocketchat-server, and the service module could simply be called rocketchat.

As for the error, aside from ignoring it, the only thing I can think of that is somewhat reasonable is to replace the `AppUpdater.js` in the asar archive with with a Nix-friendly neutered version.
