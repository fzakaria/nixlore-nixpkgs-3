From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Sun, 16 Apr 2017 21:32:52 +0000
Message-ID: <23026.c294375542@nixpkgs.nixlore.dev>
In-Reply-To: <23026@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#issuecomment-294375542
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The moment we get a .9 release we can remove that entire patch phase since
the other thing in there is also fixed.
On Sun, Apr 16, 2017 at 17:31 Daniel Peebles <pumpkingod@gmail.com> wrote:

> A bug that's fixed upstream but I need a 1.11.9 release :) basically the
> forward schema compatibility in 1.11 missed a corner case and failed during
> read-only evaluations with nix-instantiate. On my phone right now but if
> you check recently closed issues/PRs on Nix repo you'll see it.
> On Sun, Apr 16, 2017 at 17:25 Shea Levy <notifications@github.com> wrote:
>
>> *@shlevy* approved this pull request.
>> ------------------------------
>>
>> In pkgs/tools/package-management/nix/default.nix
>> <https://github.com/NixOS/nixpkgs/pull/23026#discussion_r111692416>:
>>
>> >      patchPhase = ''
>>        substituteInPlace src/libexpr/json-to-value.cc \
>>          --replace 'std::less<Symbol>, gc_allocator<Value *>' \
>>                    'std::less<Symbol>, gc_allocator<std::pair<const Symbol, Value *> >'
>> +
>> +      sed -i '/if (settings.readOnlyMode) {/a curSchema = getSchema();' src/libstore/local-store.cc
>>
>> What's this?
>>
>> —
>> You are receiving this because you were mentioned.
>> Reply to this email directly, view it on GitHub
>> <https://github.com/NixOS/nixpkgs/pull/23026#pullrequestreview-32951766>,
>> or mute the thread
>> <https://github.com/notifications/unsubscribe-auth/AAAKP8PlraC3ZSCW6ce1QYWqfHAwq1H2ks5rwodVgaJpZM4MGnd5>
>> .
>>
>
