From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make zshrc more predictable
Date: Sun, 14 May 2017 20:46:31 +0000
Message-ID: <25648.c301338802@nixpkgs.nixlore.dev>
In-Reply-To: <25648@nixpkgs.nixlore.dev>
References: <25648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25648#issuecomment-301338802
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an ordering problem indeed.

The default value of `promptInit` sets the prompt theme. In my PR it is executed last. This means that it will override what oh-my-zsh sets.
However, if I move `promptInit` up, any code that I will add to it to customize the prompt will be overridden by oh-my-zsh.

Like the other configurable snippets, I suggest removing `promptInit`'s default value. The original content can be pasted higher up in the concatenated file while the customized lines will be left where they currently stand, i.e. at the end of the file.

I just force-pushed this change. What do you think @Ma27 ?

(I didn't test the changes yet because my system is currently updating and it is taking forever)

EDIT: I just tested the changes and it seems to be working.
