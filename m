From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow root login with password into installation image
Date: Sat, 26 Nov 2016 15:08:05 +0000
Message-ID: <20718.c263068153@nixpkgs.nixlore.dev>
In-Reply-To: <20718@nixpkgs.nixlore.dev>
References: <20718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20718#issuecomment-263068153
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using SSH keys in this case. As a workaround and if you don't have your pubkeys hosted anywhere you can just use Github and do something like:

    mkdir ~/.ssh; curl https://github.com/bachp.keys > ~/.ssh/authorized_keys

But I also agree that password authentication for root should be enabled in installer images by default. It should be even safe by default because root doesn't have a password set by default. :+1:
