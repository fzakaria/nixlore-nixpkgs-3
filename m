From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualbox-image: format bool params to on/off
Date: Sat, 22 Feb 2020 17:41:33 +0000
Message-ID: <80807.c589980362@nixpkgs.nixlore.dev>
In-Reply-To: <80807@nixpkgs.nixlore.dev>
References: <80807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80807#issuecomment-589980362
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, I didn't consider that. Let me think how to both deduplicate these utilities and keep the behavior you've referenced (probably via `makeScope`?). Ensuring that `toGNUCommandLine { mkOptionName = k: "--${k}"; }` works as expected is definitely important.
