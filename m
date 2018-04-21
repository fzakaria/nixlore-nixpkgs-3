From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy for outdated packages
Date: Sat, 21 Apr 2018 06:33:30 +0000
Message-ID: <39282.c383271905@nixpkgs.nixlore.dev>
In-Reply-To: <39282@nixpkgs.nixlore.dev>
References: <39282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39282#issuecomment-383271905
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, you are referring to this Mono bug:
http://www.mono-project.com/docs/about-mono/vulnerabilities/#string-to-double-parser-bug
correct? I will look into switching us from defaulting to mono40 to mono58 (with some overrides for legacy software).

Hydra used to email when packages broke but I think this has been disabled for some reason. For something like Mono, it will rarely break on Hydra - but that doesn't mean it's not insecure. [Vulnix](https://github.com/flyingcircusio/vulnix) is what we use to identify vulnerabilities and it catches most things.
