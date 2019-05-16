From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Make systemd support configurable
Date: Thu, 16 May 2019 19:18:56 +0000
Message-ID: <61581.c493197903@nixpkgs.nixlore.dev>
In-Reply-To: <61581@nixpkgs.nixlore.dev>
References: <61581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61581#issuecomment-493197903
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And, actually: in this case, of adopting my suggested change from the last comment -- I probably would just not even include `useSystemd ? false` as a parameter, since there is, AFAICS, little reason to avoid it otherwise.

I wouldn't block this change if it was left in -- it's just that I don't think it's very useful at all, given the proposed change, and if we add it, we can't easily remove it later since someone might use it (even for odd or strange reasons), effectively locking us into supporting it.
