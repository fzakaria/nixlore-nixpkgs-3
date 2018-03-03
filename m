From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Replace `assert` with `meta.broken`
Date: Sat, 03 Mar 2018 20:06:01 +0000
Message-ID: <36229.c370175850@nixpkgs.nixlore.dev>
In-Reply-To: <36229@nixpkgs.nixlore.dev>
References: <36229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370175850
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you over-complicate the problem. Most of the time you can see if the `buildInput` list is correct by the `configure` output log. It's super-cheap. So you can reasonably exhaustively check use flags for most of the packages of `nixpkgs`.

For packages with massive amounts of use flags (like `ffmpeg`) fuzzing `*Support` flags one by one would already be uber-helpful and would find 99% of the errors in minutes.

I imagine that to work like this:

- it sets all use flags to `false`, computes `buildInput` (lazy!), runs `configure`, checks the log for references,

- then it overrides flags one by one with `true`, computes new `buildInput`s, runs `configure`, looks at the log, checks that it now uses the new `buildInput`s.

All of that would not work with overrides with `null`s.

To answer https://github.com/NixOS/nixpkgs/issues/35906#issuecomment-370157300

> `null` provides a way to quickly remove some dependencies without adding extra support into packages.

I agree. But I consider that to be a hack and I think it should be treated as a hack. Normally, things should be put under flags.

Also, note that the composition of use flags and fuzzing makes maintenance burden _less_, not more: you add a new use flag, then you add the corresponding `buildInput`s, ask the fuzzer to fuzz it, get to see whenever the build would be likely to succeed and do what you expect in seconds instead of hours.
