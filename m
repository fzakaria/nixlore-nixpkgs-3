From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security: don't use sudo.extraRules for wheel rule
Date: Wed, 15 Jan 2020 11:32:36 +0000
Message-ID: <58396.c574620414@nixpkgs.nixlore.dev>
In-Reply-To: <58396@nixpkgs.nixlore.dev>
References: <58396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58396#issuecomment-574620414
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My sincere apologies for ghosting on this PR, people! :grimacing:   
I forgot I'd had this open. I've rebased and pushed a change to use `mkBefore` instead.  

I think it does need to be within the list, otherwise the resulting expression from the `mkBefore` will just be an attrset, but `extraRules` should be a list.

EDIT: Hmm, perhaps not (given the error from the hydra build). I'll try and get this working nicely
