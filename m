From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem setting typelibs
Date: Tue, 28 Nov 2017 03:04:14 +0000
Message-ID: <25493.c347399338@nixpkgs.nixlore.dev>
In-Reply-To: <25493@nixpkgs.nixlore.dev>
References: <25493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25493#issuecomment-347399338
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[gobjectIntrospection’s setup hook](https://github.com/NixOS/nixpkgs/blob/7df685392078deac1c1ba67242b7b931bc2f00ae/pkgs/development/libraries/gobject-introspection/setup-hook.sh) is what adds the typelibs to the environment variable. The `wrapProgram` invocation is copying the value of the variables during build into a wrapper, which passes them to the wrapped executable when it is run. Just calling `wrapProgram` and adding the dependencies that provide the typelibs to `buildInputs` should be enough.
