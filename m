From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkt: 0.14.0 -> 0.15.0
Date: Thu, 21 Jan 2016 21:22:23 +0000
Message-ID: <12323.c173711578@nixpkgs.nixlore.dev>
In-Reply-To: <12323@nixpkgs.nixlore.dev>
References: <12323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12323#issuecomment-173711578
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar are you referring to building systemd within the rkt build? the rkt build system has a stage1 flavor named _src_, where it does exactly that. I've also noticed that rkt won't find the systemd libraries, effectively a failure in https://github.com/coreos/go-systemd/blob/7f0723f2757beb369312e795c56cb681a928d7c7/util/util.go#L89. I'm not sure what's the best solution. any suggestions to the rkt build system are welcome.
