From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [doc] Add example on how to override compile flags for a package
Date: Fri, 24 Feb 2017 21:06:58 +0000
Message-ID: <23123.c282404519@nixpkgs.nixlore.dev>
In-Reply-To: <23123@nixpkgs.nixlore.dev>
References: <23123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23123#issuecomment-282404519
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about moving that utility function to `lib/` instead? While much more convenient than the expanded form, it makes the example less crisp, imo. Consider that readers must 1) process more information in total; 2) spend more effort to parse out the relevant parts of the example. I think it'd be better if the cflags example was more in line with the `separateDebug` example above it. 

(As a side note, I think the cflags example is strictly redundant in the context of a function reference, as it fails to teach the reader anything new about `overrideAttrs`, but I suppose we can find a better home for it later).
