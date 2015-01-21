From: "oconnorr" <oconnorr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] GCE updates to ntp server and to fetch all ssh keys
Date: Wed, 21 Jan 2015 17:01:14 +0000
Message-ID: <5515.c70876135@nixpkgs.nixlore.dev>
In-Reply-To: <5515@nixpkgs.nixlore.dev>
References: <5515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5515#issuecomment-70876135
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I definitely agree about mktemp.  I'll look into doing that.

I think we should download files even if k.path exists, but this policy decision is debatable.  The reason I think the metadata server's SSH keys should take priority is the following use case.  You have a running VM.  You pause it and clone the server to a second one.  You now want to log into the second server, but you want to give it new host keys.  It's easier to manage all the host keys in the metadata server and it means the host key is correct from the first time the cloned machine boots up.
