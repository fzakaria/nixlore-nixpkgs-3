From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: init at 2018-05-31
Date: Sat, 07 Jul 2018 02:26:23 +0000
Message-ID: <43018.c403182398@nixpkgs.nixlore.dev>
In-Reply-To: <43018@nixpkgs.nixlore.dev>
References: <43018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43018#issuecomment-403182398
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> fatal: Unable to look up github.com (port 9418) (Name or service not known)
>
> Is this because it uses git:// instead of https://?

No, this is a temporary error in host name resolution. It almost never happens on properly set up hosts and I have not seen it from the bot before, but it is possible. (EDIT: /cc @grahamc)

> That's exactly the hash I get on my Linux and Nixos boxes, so I must have something wrong on my darwin box.

Could you copy the store path from the Darwin box onto the Linux box (with `rsync -a`) and compare them (with `git diff --no-index`)?
