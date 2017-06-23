From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible strategy to resolve the neverending CoreFoundation purity woes on Darwin
Date: Fri, 23 Jun 2017 18:17:36 +0000
Message-ID: <24693.c310737377@nixpkgs.nixlore.dev>
In-Reply-To: <24693@nixpkgs.nixlore.dev>
References: <24693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24693#issuecomment-310737377
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the strategy, since I'm having free time issues:

1. Adjust our pure CF library's install name explicitly to say `@rpath/CoreFoundation`. This means that anything linking against it (regardless of what path it lives at) will actually refer to `@rpath/CoreFoundation` rather than the path we pass in.
2. Adjust our `ld-wrapper` to automatically add an `-rpath ${CF}` to everything we link. This should ensure that everything works as it does today, given part 1
3. Make the behavior in part 2 conditional on a stdenv variable that the `frameworks` derivations would set as a build hook, so `ld-wrapper` could optionally add an `-rpath` pointing at `/System/Library/Frameworks/CoreFoundation.framework` if that variable is set

This means that any time you pull in `frameworks.X`, a build hook would set something like `RPATH_SYSTEM_COREFOUNDATION`, which would tell `ld-wrapper` to change the rpath to the impure CF. That would mean that even libraries built much earlier in the dependency hierarchy would get _retroactively_ linked at runtime against the system CF, despite being built against the pure one.

Another way of describing the strategy is to use the `@rpath` as a late-binding mechanism for CF specifically. And possibly SystemConfiguration.framework and anything else that might need it.

Does that make sense?
