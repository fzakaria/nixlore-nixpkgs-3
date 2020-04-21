From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 21 Apr 2020 14:16:58 +0000
Message-ID: <76653.c617208827@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-617208827
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> > Is this in your store or the virtualised test's store?
> 
> Hah, true, the VM has its own store. I didn't know. Mind = blown.
> 
> > We can either ignore the issue and hope we don't accidently put any agda-lib files in the store again or we can put on `--local-interfaces` everywhere
> 
> I guess for a research level experimental language that's kind of ok for the time being, but not permanently so. It introduces a nasty kind of state. If someone puts an `.agda-lib` in the store, (e.g. by using my faulty branch even once) then their `/nix/store` is broken. (I think the deeper issue is that nix allows single files in the store, they should always be in directories.) One needs to remove the gc roots and run `nix-collect-garbage` to fix.

Ideally this will be fixed in a future version of Agda
