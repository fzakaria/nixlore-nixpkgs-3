From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGithub packages should imply github url in metadata
Date: Wed, 04 May 2016 19:53:24 +0000
Message-ID: <15227.c216982310@nixpkgs.nixlore.dev>
In-Reply-To: <15227@nixpkgs.nixlore.dev>
References: <15227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15227#issuecomment-216982310
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unaware of a mechanism that would allow `fetchFromGitHub` to affect the `meta` attribute directly. I think that would need to be handled in an outer layer, say, in a `buildFromGitHub` type of function (which would fill in a missing `meta.homepage` with `src.url`).
