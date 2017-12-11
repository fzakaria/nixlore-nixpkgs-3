From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Python language server provider
Date: Mon, 11 Dec 2017 05:04:02 +0000
Message-ID: <31180.c350623312@nixpkgs.nixlore.dev>
In-Reply-To: <31180@nixpkgs.nixlore.dev>
References: <31180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31180#issuecomment-350623312
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please test with sandboxing enabled. There are some dependencies missing which pip will try to fetch via network. We generally don't want that in our packages and if it is really necessary, the expression should be a fixed-output derivation. Shouldn't be needed in this case, though.
