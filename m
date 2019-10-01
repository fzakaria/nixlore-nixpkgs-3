From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-environment: fix variable substitution
Date: Tue, 01 Oct 2019 14:19:58 +0000
Message-ID: <70137.c537059022@nixpkgs.nixlore.dev>
In-Reply-To: <70137@nixpkgs.nixlore.dev>
References: <70137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70137#issuecomment-537059022
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, although we're doing something a bit weird here in matching up normal environment variables and `PAM_ITEMS`. I'm not sure that there are many things which have sensible interpretations as environment variables and also as `PAM_ITEMS`. We could try and replace all other environment variables with `${VAR}`, but I'm not confident in writing something that will match all environment variable dereferences :sweat_smile:
