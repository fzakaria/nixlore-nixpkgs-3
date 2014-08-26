From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Stdenv depcheck
Date: Tue, 26 Aug 2014 09:19:20 +0000
Message-ID: <3783.c53395025@nixpkgs.nixlore.dev>
In-Reply-To: <3783@nixpkgs.nixlore.dev>
References: <3783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3783#issuecomment-53395025
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: there are no security issues in network/authentication/authorization sense.  What I meant is more like programming safety.  By doing disallowReferences, you defend against already happened threats, by doing allowReferencesRec you only allow the correct output, no matter what.

About closure size: I think that's not the only issue.  Conceptual clarity and cleanness/beauty is also important. I'm annoyed by having three zlibs in a minimal nixpkgs based system.  Same goes for having multiple GCC/Glibc in stdenv if someone makes an accidental mistake, regardless their size.

If we want to support something like allowReferencesRec in Nix, then I think the following primitive would be the most useful:
- like allowReferences,
- but when checking, it gathers all the recursive runtime references (requisites) to a list,
- those requisites all have to be mentioned otherwise we issue an error.

So e.g. if you currently mention gcc-wrapper, you don't have to mention bash anymore, because gcc-wrapper depends on bash.  With this new allowedRequisites, you would have to mention bash explicitly.

If we do this, then this pull request will get a lot shorter, because it will be enough to do a enumeration of allowed requisites in the last stdenvLinux derivation, never in the middle.

Actually, since allowedReferences currently only used with this intention in nixpkgs, so maybe we can just modify the meaning of allowedReferences to be like this.  But I put this decision in your hand, I'm happy to call this new feature allowedRequisites.

Please get back to me on this design, so I can implement it in Nix if you agree.

About gcc build time: I think it's still worth it in spite of the build time.  Usually people install the stdenv from binary cache anyways or build it once only.  But I will do some benchmark when I have these new stages and try to disable e.g. C++/ObjC/whatever in the first stage and report back on time increase.

About zlib #3790: although I said it's a demonstration, it's a real pull request too, so I actually want to propose that for merging into staging, so please review it when you have some time.
