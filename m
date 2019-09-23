From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: make time-sync.target block until initial adjustment with all NTP daemons
Date: Mon, 23 Sep 2019 10:39:12 +0000
Message-ID: <51338.c534045892@nixpkgs.nixlore.dev>
In-Reply-To: <51338@nixpkgs.nixlore.dev>
References: <51338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51338#issuecomment-534045892
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I would prefer if this would not delay my laptop/desktop bootup time, where I don't care about clock skew at all similar to: #44524 (comment)
> 
> `time-sync.target` is only depended upon by few critical services (Ceph and Cockroach as of this writing) and `multi-user.target` isn't one of them -- though bringing _in_ Ceph on your desktop or Laptop will transitively do so. If your system requires software that must have accurate time-synchronization, then it's unavoidable: it's a correctness concern.
> 

Sounds good to me then.
