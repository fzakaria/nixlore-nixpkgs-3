From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add prelink package
Date: Mon, 13 Oct 2014 14:37:40 +0000
Message-ID: <3317.c58900952@nixpkgs.nixlore.dev>
In-Reply-To: <3317@nixpkgs.nixlore.dev>
References: <3317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3317#issuecomment-58900952
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I created a VM and tried prelinking everything under /nix/store (impure alert!). I tested the impact of prelinking by running a build of cscope 10 times with and without prelinking, and the prelinking brought down the time from 11m31s to 11m03s. 

So there is some minor improvement in this basic test, 4-5%. If hydra could do the prelinking that'd be worth it. It could do the prelink across all jobs in a jobset, incrementally. It wouldn't have to re-prelink existing results since they already have static dependencies, so it would be pure.
