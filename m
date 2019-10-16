From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-blackbox-exporter: coercing cfg to path
Date: Wed, 16 Oct 2019 17:50:45 +0000
Message-ID: <71243.c542817118@nixpkgs.nixlore.dev>
In-Reply-To: <71243@nixpkgs.nixlore.dev>
References: <71243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71243#issuecomment-542817118
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to add, that I'm a bit torn about this workaround, as it's not overly idiomatic and it might not be obvious to the user that the file that is actually being run against is a copy in the store. 

This could also lead to confusion when modifying the original out-of-store config file and restarting the service manually. Maybe there is some nifty way to get symlinks added to the sandbox that I'm not aware of yet.

So maybe just throwing a meaningful error at the user is more straightforward overall.
