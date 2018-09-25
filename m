From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: fix module and corresponding test
Date: Tue, 25 Sep 2018 13:47:03 +0000
Message-ID: <43844.c424349774@nixpkgs.nixlore.dev>
In-Reply-To: <43844@nixpkgs.nixlore.dev>
References: <43844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43844#issuecomment-424349774
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've found why systemd was killing a unit while despite of `infinity` timeout. It's because the test was overriding that `infinity` to 10 minutes.

I've pushed a change increasing this to 30 minutes, let's try again - maybe it'll be able to finish when not experiencing random kills.
