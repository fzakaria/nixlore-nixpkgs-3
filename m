From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package tests
Date: Sat, 09 Nov 2019 10:37:22 +0000
Message-ID: <27604.c552087632@nixpkgs.nixlore.dev>
In-Reply-To: <27604@nixpkgs.nixlore.dev>
References: <27604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27604#issuecomment-552087632
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think tooling is a nice solution for this. As long as running tests is optional, many people won't run them when making changes. Also many people will install broken packages from hydra without knowing they are broken. I like @Profpatsch's approach much better (inverting the dependencies so that the packages depend  on their tests, IIRC).

I'm not saying that `passthru.tests` is bad, just that its not optimal in my view.
