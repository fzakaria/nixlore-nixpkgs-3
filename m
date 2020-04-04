From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add statements option to replace the ensureDatabases and ensureUsers options
Date: Sat, 04 Apr 2020 18:52:06 +0000
Message-ID: <84146.r387722861@nixpkgs.nixlore.dev>
In-Reply-To: <84146@nixpkgs.nixlore.dev>
References: <84146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84146#pullrequestreview-387722861
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your work!

I have to admit though that the more I think about it, the more I think that people should take care of their databases rather than modules, but this is IMHO the right place to discuss this issue :sweat_smile: 

> add a statements (this is a horrible name, please someone come up with a better one)

probably `idempotentStatements`? (I know, I'm very bad at naming, but this would make it at least a bit clearer).

> replace all usage of ensureDatabases and ensureUsers in NixOS with the new statements option

How about opening e.g. a discourse thread as soon as we've discussed the basics of this change? Would like to hear opinions of a few more maintainers.

> which @Ma27 ended up being the victim of, see the recent matrix-synapse fiasco for details on that

For the record, we're talking about #80447.

> It isn't reproducible and if we extend the option any further there is serious potential using that option could end up eating your data.

Correct me if I'm missing something, but this usually shouldn't happen with `ensure*`, right? The main issue is that it gives false promises: with those options you can declare that e.g. a user `X` should exist with a given configuration, but this is **not** ensured if `X` exists already. In that case, the DB user `X` is not touched.
