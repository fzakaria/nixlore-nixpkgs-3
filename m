From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl service pack
Date: Wed, 15 Jun 2016 20:31:03 +0000
Message-ID: <16217.c226310622@nixpkgs.nixlore.dev>
In-Reply-To: <16217@nixpkgs.nixlore.dev>
References: <16217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16217#issuecomment-226310622
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also are linuxHeaders supposed to be included as part of the libc? Maybe having a package called base or something that depends on libgcc linuxHeaders and glibc would be good. So that if someone want's to use a different libc they can just override the libc without having to figure out how to include libgcc and linuxHeaders.

Also I think that the dynamic linker name should be an attribute of libc, so that we can move that logic out of build support. Probably moving libc specific configure flags out into the libc's might be a good idea, and if there aren't any either complain it's an unsupported combination of libc/compiler. To modularize our toolchain/libc options/combinations, we should specify some sort of interface for the various components, maybe starting with libc.

Does someone have some thoughts on this stuff?
