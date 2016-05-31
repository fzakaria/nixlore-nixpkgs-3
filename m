From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Declarative nginx module with ACME support
Date: Tue, 31 May 2016 16:36:51 +0000
Message-ID: <15862.c222745866@nixpkgs.nixlore.dev>
In-Reply-To: <15862@nixpkgs.nixlore.dev>
References: <15862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15862#issuecomment-222745866
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy to finally see these updates to the nginx module.
But I agree with @shlevy that this is likely to be a breaking change for existing users. Instead of replacing the `httpConfig` setting and giving it new semantics, we could keep it and only use the new defaults if it's empty. We'd probably need something like `httpConfigAppend`.
I think I've seen such an approach in other modules.

Also: Does this work when the user wants no SSL and does not set `sslCertificate{,Key}` ? Not sure about whether `types.path` allows `null`.

And last thing for now: I dislike the mixup of `enableSsl` and `forceSsl`.
Either add an assertion that `forceSsl -> enableSsl` or remove most checks `if ssl` with `if enableSsl` where apropriate.
