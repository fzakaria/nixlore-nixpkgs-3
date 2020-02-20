From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] common-updater-scripts: Handle errors in src hashing
Date: Thu, 20 Feb 2020 06:24:17 +0000
Message-ID: <80562.c588631006@nixpkgs.nixlore.dev>
In-Reply-To: <80562@nixpkgs.nixlore.dev>
References: <80562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80562#issuecomment-588631006
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I accidentally made it include SRI-like prefix even when the SRI hash was not previously used. That should be fixed now.

I also fixed the issue when SRI hashes containing `+` were not being replaced by the temporary nil hash due to regex considering it a special character.
