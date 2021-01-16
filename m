From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Sat, 16 Jan 2021 11:31:04 +0000
Message-ID: <83479.c761548280@nixpkgs.nixlore.dev>
In-Reply-To: <83479@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#issuecomment-761548280
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I don't know that we will get a response from @Valodim -- do you have an opinion on the above? The main part is this:

> If we decide to keep the SSL options, then it's really just host and openFirewall that could potentially be eliminated. If non-local use is, as you say "not really the intended way of using it", then I think openFirewall can be dropped. It's also easy for users to work around if they do end up needing it. I'm not sure which local-only use cases would require changing host, but I'm not certain that there aren't any, and it's a one-liner that sets an env var, so supporting it is easy. My inclination would be to leave it.

Basically, we are just mapping nix options to ETESYNC environment variables for the most part, and I'm inclined to allow setting all of the supported variables. `openFirewall` is something I could drop - I don't really have an opinion on that since I don't use it.
