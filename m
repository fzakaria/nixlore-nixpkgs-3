From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Fri, 05 Aug 2016 16:15:18 +0000
Message-ID: <17460.c237894041@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237894041
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cleverca22 @obadz thanks to your efforts we now have the building blocks we need. 

@obadz as a chromium user what would be the most convenient way of getting the setuid helper working? Normally, we'd ask the user to simply add an entry to `setuidPrograms` but that doesn't seem to quite fit the bill in our case. 

I'm not too keen on unconditionally dumping a copy of the suid sandbox onto the user's system, although it would be the most magical solution. I guess it wouldn't be too bad if we only did that within the grsecurity module (as long as nixos continues to support unprivileged namespaces out of the box, I see no reason why anybody would want to use the suid sandbox). 

Alternatively, we could do `programs.chromium.useSuidSandbox` or something and set it to `true` within the grsecurity module. I kind of dislike enlarging `programs.*` but that'd work.

Then there's the possibility of a`security.gsecurity.supportChromiumSuidSandbox` option.

Any other suggestions?
