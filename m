From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugtrain: init at 0.4.1
Date: Sun, 06 Jan 2019 13:51:28 +0000
Message-ID: <53407.c451743180@nixpkgs.nixlore.dev>
In-Reply-To: <53407@nixpkgs.nixlore.dev>
References: <53407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53407#issuecomment-451743180
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured out that I need to use `stdenv_32bit` conditionally. I'll leave `--enable-multilib` on by default, as it only increases the closure size from 46MB to 74MB, and doesn't break `system="i686-linux"` builds 
I also added parallel building.

This is ready for review & commit now.
