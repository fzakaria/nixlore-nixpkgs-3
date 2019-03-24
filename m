From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minidlna: Allow more configuration options
Date: Sun, 24 Mar 2019 15:58:36 +0000
Message-ID: <57036.c475972273@nixpkgs.nixlore.dev>
In-Reply-To: <57036@nixpkgs.nixlore.dev>
References: <57036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57036#issuecomment-475972273
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I specifically kept mediaDirs because the service won't effectively operate without specifying media directories. Generally speaking any option for which there cannot be a default value and the user *must* specify for the service to run probably deserves a NixOS option with documentation.

I like to see the new `config` option as something which usually shouldn't be required to get a service up and running in a usable state.

The loglevel was kept for backwards compatibility, though. In a release or two it should probably be removed.
