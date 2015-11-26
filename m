From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Thu, 26 Nov 2015 09:33:51 +0000
Message-ID: <7701.c159858043@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-159858043
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other few questions:
- Why does `_moveToOutput` begins with underscore? That lets me think I'm doing something ugly and dirty. If it's an official function for multiple outputs, let's remove that underscore.
- Why is `propagatedOutputs` needed if .dev is supposed to be everything needed when used as build time dependency? I read in the code `Make the first output (typically "dev") propagate other outputs needed for development`, so `.dev` is not enough for development? This is very confusing.
- Why do we need `outputInclude` to be potentially different than `outputDev`?
- What's the exact difference between `.dev` and `.out`, and why is `.dev` the default, and why the rest has been called `.out` instead of e.g. `share` ?
