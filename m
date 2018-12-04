From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: seperate weechat-unwrapped from wrapper
Date: Tue, 04 Dec 2018 14:58:08 +0000
Message-ID: <44102.c444129198@nixpkgs.nixlore.dev>
In-Reply-To: <44102@nixpkgs.nixlore.dev>
References: <44102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44102#issuecomment-444129198
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you're saying that you can choose either:

- A bloated closure with all the optional dependencies, that pulls from the binary cache. You can then customise the plugins with `weechat.override { configure = ...; }`.
- A non-bloated closure with only the optional dependencies you specify, that has to build from source because your custom closure won't be cached. You'd customise the plugins with `weechat.override { whateverSupport = ...; }`

So the user has to basically make a tradeoff between closure size and building from source. Have I understood that correctly?
