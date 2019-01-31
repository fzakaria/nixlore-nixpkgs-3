From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Support wrapping a file system under LUKS
Date: Thu, 31 Jan 2019 09:11:45 +0000
Message-ID: <54494.c459270850@nixpkgs.nixlore.dev>
In-Reply-To: <54494@nixpkgs.nixlore.dev>
References: <54494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54494#issuecomment-459270850
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using overrideDerivation isn't any more secure than using a temporary passphrase, as anyone with access to the store can just get the passphrase from the drv. It's not critically broken, it just needs to be clear that this is not safe to use on stores which untrusted parties have access to.
