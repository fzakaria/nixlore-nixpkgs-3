From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrateTests: Fix link order test on darwin
Date: Sat, 28 Mar 2020 23:22:35 +0000
Message-ID: <83616.c605532777@nixpkgs.nixlore.dev>
In-Reply-To: <83616@nixpkgs.nixlore.dev>
References: <83616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83616#issuecomment-605532777
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 15:47 28.03.20, Daiderd Jordan wrote:
> @LnL7 approved this pull request.
> 
> Looks reasonable, assuming there's a reason to not properly link the example `libb` against `liba`.

Yeah, that was intentional since we are trying to simulate a behaviour
of cargo + rustc.

I am a bit baffled that such measures are required on Darwin. On Linux
it just works out of the box. Shouldn't this maybe be handled at a more
generic level within nixpkgs?
