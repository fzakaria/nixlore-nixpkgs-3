From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage does not work with sandbox for projects with external dependencies
Date: Sat, 25 May 2019 10:08:19 +0000
Message-ID: <61760.c495901730@nixpkgs.nixlore.dev>
In-Reply-To: <61760@nixpkgs.nixlore.dev>
References: <61760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61760#issuecomment-495901730
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I meant is because `deps` runs as a separate fixed-output derivation it should already run outside of sandbox (at least I always tested it with sandbox enabled in the past), so it's strange that there are any problems with that.

I'll test if tensorflow in particular builds when I get home ; maybe you have any smaller examples?

On May 25, 2019 12:43:35 PM GMT+03:00, Simonas Kazlauskas <notifications@github.com> wrote:
>@abbradar this issue is specifically about the current implementation
>in `buildBazelPackage` not interacting well with the sandbox – the
>since `bazel fetch` goes out into the internet (potentially) and
>`fetchAttrs` is run as part of regular build, these calls are
>terminated and build fails.>
>>
>If we want to keep the current set-up working we need to run the
>derivation generated from `fetchAttrs` outside of the sandbox.>
>>
>-- >
>You are receiving this because you were mentioned.>
>Reply to this email directly or view it on GitHub:>
>https://github.com/NixOS/nixpkgs/issues/61760#issuecomment-495897637

--
Nikolay.
