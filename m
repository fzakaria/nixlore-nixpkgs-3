From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildenv: read propagated-user-env-packages line-by-line
Date: Mon, 24 Jul 2017 11:16:48 +0000
Message-ID: <27427.c317392060@nixpkgs.nixlore.dev>
In-Reply-To: <27427@nixpkgs.nixlore.dev>
References: <27427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-317392060
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wouldn't be opposed to \0 as a deliminator. My reasoning for '\n'-deliminated was that, as we don't support arbitrary path, it is both easiest to read as a human, and easiest to work with in lousy scripting languages.

The only thing I have to say is: if we are going to use something weird (i.e. not `\n` and not ` `) then we should use one of the [ASCII delimiter characters](https://en.wikipedia.org/wiki/C0_and_C1_control_codes#Field_separators).
