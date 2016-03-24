From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deco: init at 0.0.1
Date: Thu, 24 Mar 2016 20:37:58 +0000
Message-ID: <14180.c201008417@nixpkgs.nixlore.dev>
In-Reply-To: <14180@nixpkgs.nixlore.dev>
References: <14180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14180#issuecomment-201008417
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, but I'm having second thoughts about the approach here.

I'm not sure if mentioning hsetroot and fluxbox at all has any value. They all serve the exact same purpose, right? So there'd be no point in having all three available at the same time, which the current package recipe allows.

Three possibilities: patch in only feh (or hsetroot, whichever is smallest), initialize all of them to `null` but add an assertion that least one must be non-null and patch that one in, or patch none of them in and require the user to install the preferred application into their environment (crashing at run-time due to missing optional dependencies is acceptable, IMO).

In the end, you know the software best, so I'll leave it to you to decide.
