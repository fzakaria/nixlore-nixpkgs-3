From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove .dir-locals.el
Date: Wed, 10 Oct 2018 13:28:06 +0000
Message-ID: <48157.c428571041@nixpkgs.nixlore.dev>
In-Reply-To: <48157@nixpkgs.nixlore.dev>
References: <48157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48157#issuecomment-428571041
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most valuable part of this for newbies is the indentation width, which is already covered by editorconfig.
```
13:21 <gchristensen> elvishjerricco: what features does it turn on that you don't want?
13:23 <elvishjerricco> gchristensen: It's not that I'm vehemently opposed to the feature it turns on. It's just that I don't care about it, so I'd rather not have it cluttering my emacs file, plus I can't automatically add it anyway. And seeing "You must modify your emacs config to contribute to this repo" is a big annoyance to drive-by/first-time contributors=
13:23 <gchristensen> why must you modify your emacs config?
13:23  * gchristensen isn't _trying_ to be dense :)
13:24 <elvishjerricco> gchristensen: Because it's insanely frustrating to have every new buffer (including minor ones like magit UIs) also pop up this prompt "Would you like to save these things?"
13:25 <elvishjerricco> You can't tell it to *stop* asking (nor should you have to)
13:25 <gchristensen> elvishjerricco: I think I'm missing something, and I'm trying to understand what it is I'm missing -- not challenging that it is a frustrating experience
13:25 <gchristensen> elvishjerricco: dir-locals doesn't get dynamically loaded, but is instead appended to your emacs init.el or whatever?
13:26 <elvishjerricco> gchristensen: emacs asks if you'd like to apply the variables in every new buffer you open. Then, if you'd like it to stop prompting, your only option is to tell it to write to your emacs config that you trust these particular variables, so it'll open new buffers (and use the enabled features) without the prompt.
13:26 <gchristensen> ahh it has to write the trust status
13:27 <elvishjerricco> So with magit, you press one key per action you're trying to take. Each key you press opens this prompt
13:27 <gchristensen> makes sense
```
