From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] mpd: 0.20.13 -> 0.21.16
Date: Wed, 28 Aug 2019 15:30:31 +0000
Message-ID: <57608.c525798059@nixpkgs.nixlore.dev>
In-Reply-To: <57608@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608#issuecomment-525798059
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, logging directly to the journal should be done in the user service from home-manager as well. But since home-manager is a separate repository, this cannot be done atomically. It is better to keep the syslog support and update home-manager in a follow-up step. I initially meant to remove `syslog` support but I changed my mind on it. `syslog` support has no extra dependencies so it's there is no cost anyway.
