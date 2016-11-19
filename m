From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option to disable binary cache
Date: Sat, 19 Nov 2016 13:44:28 +0000
Message-ID: <20542.c261714703@nixpkgs.nixlore.dev>
In-Reply-To: <20542@nixpkgs.nixlore.dev>
References: <20542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20542#issuecomment-261714703
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Barring impurities, the substitute you get from the cache should be the exact same thing you'd end up with by building it yourself. I prefer to think of it not as "building software" but as selecting from an immutable universe of artefacts (aka the Store). The fact that this sometimes involves running build commands locally is conceptually irrelevant.

I could see a case for privacy, however. I think the most reliable way to achieve this is to blackhole requests to cache.nixos.org.
