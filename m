From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: gmime3: init at 3.0.1
Date: Tue, 05 Sep 2017 14:54:46 +0000
Message-ID: <28796.c327201484@nixpkgs.nixlore.dev>
In-Reply-To: <28796@nixpkgs.nixlore.dev>
References: <28796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28796#issuecomment-327201484
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Servilio Afre Puentes <notifications@github.com> writes:

>> Seems we did some duplicate work here (I came here from notmuch ML discussion).
>
> Yes, I recognize your username :)
>
>> Notable differences I see from my expression
>>
>> - I dropped `libgpgerror` from the `buildInputs` as there were no references to it in the source.
>
> I hadn't looked into this, will now.
>
>> - I left `gobjectIntrospection` in `nativeBuildInputs` in my expression. I'm not sure about which is the correct way.
>
> That's the right way.
>
>> Also, I think changes to `notmuch` should be in a separate PR.
>
> +1
>
>> My changes there are much bigger (all the tests pass!) but I'm not satisfied with them yet (see discussion in notmuch ML).
>
> Can you create a MR or point to the branch where you have these changes, please?

https://github.com/NixOS/nixpkgs/compare/master...oxij:pkg/notmuch-with-new-gmime

The patch assumes `gmime-3` as the default gmime (not included in the
branch).

In principle, the expression should work (all the tests pass), but I
wanted to create a PR after I understood whenever all that patching in
`postPatch` is really necessary with `gmime-3`. It doesn't look like it
references any of those `bin/gpg` in the output which looks strange to
me.
