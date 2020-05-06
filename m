From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio package broken (on hardened NixOS)
Date: Wed, 06 May 2020 06:44:27 +0000
Message-ID: <86993.c624471497@nixpkgs.nixlore.dev>
In-Reply-To: <86993@nixpkgs.nixlore.dev>
References: <86993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86993#issuecomment-624471497
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(#86993)
Reply-To:
Priority: Normal
In-Reply-To: <NixOS/nixpkgs/issues/86993/624464260@github.com>

running pio with sudo is definitely not the way to go.

>   So this means I can't use platformio without compromising my security?

That very much depends on how you define "compromising my security". Security isn't absolute.

If the question is "am I able to run applications in an fhsenv without user namespace support", then the answer is "no, not currently". Just as well as there are several other mitigations against exploits one could potentially put in place that would limit ones ability to use other programs.

If you really want to use pio without user namespace support, I guess the way forward is to patch pio to not depend on being run inside an FHS-like environment, which is however likely to be a ton of work for very little (how much is obviously debatable) gain.

>   I should just tread carefully whenever using any package that creates an fhsenv.

I don't see a reason to treat fhsenv applications any differently from non-fhsenv applications. You just will not be able to run them without userns support.
