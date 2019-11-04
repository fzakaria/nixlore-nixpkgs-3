From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxConfig: fix deps and cross-compiling behavior
Date: Mon, 04 Nov 2019 08:39:24 +0000
Message-ID: <72287.c549261193@nixpkgs.nixlore.dev>
In-Reply-To: <72287@nixpkgs.nixlore.dev>
References: <72287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72287#issuecomment-549261193
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Fixed.

Cross compiler is not used, so I don't provide `CROSS_COMPILE`.
But it will cause the comment `# Compiler: gcc ...` in output file to be build CC instead of cross CC. 
It's just a comment, but does it matter?
