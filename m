From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home-assistant setup
Date: Sat, 09 Feb 2019 14:28:55 +0000
Message-ID: <55479.c462049055@nixpkgs.nixlore.dev>
In-Reply-To: <55479@nixpkgs.nixlore.dev>
References: <55479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55479#issuecomment-462049055
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The `frontend` field should be empty, not `{}`

You specified `frontend = { }` in your `config`. You can alternatively specify `frontend = null`, but there seems to be no way to make remarshal produce `frontend: `. However, this shouldn't make any difference to Home Assistant.

> * The `server_port` should be an integer not between quote

Indeed. This should be an integer: https://www.home-assistant.io/components/http#server_port. I have pushed efe98cbdc891b45ec780d57c9debfb091d18461f.
