From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate service: allow customisation
Date: Tue, 17 Jun 2014 18:44:44 +0000
Message-ID: <2963.c46348376@nixpkgs.nixlore.dev>
In-Reply-To: <2963@nixpkgs.nixlore.dev>
References: <2963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2963#issuecomment-46348376
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really ambivalent about this... (extraFlags vs many specific options) :-/

Going for full documentation of every configuration option (I'm thinking env vars, command line switches, every config file option) is a huge task. But it can also bring really awesome features, like @Fuuzetsu says above. I'm also imagining a future where there's auto-completion _and documentation hints_ for when editing configuration.nix...

On the other hand, `extraFlags` is super simple and flexible... and is not tied to a particular version of a service. Well, if the command line flags of a service changes between versions, there will be breakage. But with extraFlags it's the users that will have to deal with it, not nixos maintainers.

Another thing I've been thinking of, is that we should have a way to group documentation for "services.<some-service>.*" into its own section, and have a way to write some "overview" documentation before all the specific options. I think the "flatness" of "man configuration.nix" and http://nixos.org/nixos/manual/#ch-options is becoming an issue.
