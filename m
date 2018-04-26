From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot2: configure dhparams generation for ssl_dh
Date: Thu, 26 Apr 2018 10:44:51 +0000
Message-ID: <39288.c384595333@nixpkgs.nixlore.dev>
In-Reply-To: <39288@nixpkgs.nixlore.dev>
References: <39288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39288#issuecomment-384595333
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to go with @qknight 's PR for now -- yours generates dhparams unconditionally. Also you don't need to add `requires` or `before` to `dovecot2.service` -- dhparams unit makes itself running before service with the same name as the param automatically.
