From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh-add doesn't work anymore
Date: Mon, 19 Nov 2018 10:48:26 +0000
Message-ID: <50455.c439850728@nixpkgs.nixlore.dev>
In-Reply-To: <50455@nixpkgs.nixlore.dev>
References: <50455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50455#issuecomment-439850728
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, looking at that code it appears that there is some assumption that `XDG_RUNTIME_DIR` is set, which AFAIK is an *invalid* assumption. 

https://github.com/NixOS/nixpkgs/issues/46826 seems related.

The manual does not even include the word XDG_RUNTIME_DIR.
