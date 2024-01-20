From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow boot due to dhcpcd (tracking issue)
Date: Sat, 20 Jan 2024 08:27:15 +0000
Message-ID: <60900.c1901943456@nixpkgs.nixlore.dev>
In-Reply-To: <60900@nixpkgs.nixlore.dev>
References: <60900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60900#issuecomment-1901943456
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another attempt to get rid of the patch is here: https://github.com/NixOS/nixpkgs/pull/258680, and I expect this one will not be reverted.

I *think* we can close this, even though dhcpcd is itself still slow due to conflict detection (there might be an option to turn that off, but you could also set `useNetworkd` which also fixes this).
