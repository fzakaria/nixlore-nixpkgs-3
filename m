From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Wed, 25 Mar 2020 06:57:05 +0000
Message-ID: <82939.c603673963@nixpkgs.nixlore.dev>
In-Reply-To: <82939@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#issuecomment-603673963
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally! :tada:  I got it working (at least to some extent).

For the record, in case this information will ever be useful for someone else (or future me):

I got much more information about the crash by running Linphone as `linphone --verbose`:

```
[08:12:55:131][Error]Core:linphone: Could not load grammar vcard_grammar because the file could not be located.
[08:12:55:131][Fatal]Core:linphone: Unable to load VCARD grammar.
terminate called without an active exception
Aborted (core dumped)
```

This missing grammar file was found under `share` directory of `belcard` dependency. I don't know if it's somehow possible to define a dependency in such a way that Linphone would search for the dependency's `share` directory. So, now I just copied the file under `$out/share`. I found a few more missing files when running Linphone like this and I copied those missing files also under `$out/share`. Then, finally, it worked!

What works:

- I signed in with my SIP account.
- I had an encrypted video call. Video, audio and encryption worked.

What didn't work:

- With some sign-in options, Linphone just crashed. It might be because of my account is a bit atypical as I manually resetted my linphone.org account password, so maybe some sign-in methods cannot handle this. So it could be a bug upstream or some packaging issue, I don't know. Anyway, I was able to sign in with custom SIP account option.

I didn't yet squash the fixup commits.
