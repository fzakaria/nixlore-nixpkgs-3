From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: Fix wrong fluidsynth version
Date: Mon, 03 Jun 2019 13:20:43 +0000
Message-ID: <62538.c498253689@nixpkgs.nixlore.dev>
In-Reply-To: <62538@nixpkgs.nixlore.dev>
References: <62538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62538#issuecomment-498253689
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 It needs one for 19.03, which is where I discovered it. It looks like 058e787beaac05b8b4e1a7883ea9bbafb0953797 moved fluidsynth from 1.x to 2.x, which is why I didn't see this on 18.09. This major version change may have broken other packages, but I am not sure how common gzdoom's approach is (loading at runtime likely via dlopen rather than linking).

Is it customary for me to do backports myself where applicable? I've only ever done PRs for master.
