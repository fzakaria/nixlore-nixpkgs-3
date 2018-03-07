From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tomcat: allow verbatim config override
Date: Wed, 07 Mar 2018 10:12:40 +0000
Message-ID: <35443.c371090156@nixpkgs.nixlore.dev>
In-Reply-To: <35443@nixpkgs.nixlore.dev>
References: <35443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35443#issuecomment-371090156
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@polynomial Could you just change these two things?

- change `javaOpts` and `catalinaOpts` to type `type = types.either (types.listOf types.str) types.str;` and put a `toStrings` from `builtins` where they are used to convert them?
- remove "ERRFILE=SYSLOG" and "OUTFILE=SYSLOG" again and make sure log files work as advertised

I think other stuff should be not solved in the scope of this pull request.
