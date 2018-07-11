From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-option: don't abort in case of evaluation errors
Date: Wed, 11 Jul 2018 22:38:32 +0000
Message-ID: <43147.c404332406@nixpkgs.nixlore.dev>
In-Reply-To: <43147@nixpkgs.nixlore.dev>
References: <43147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43147#issuecomment-404332406
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil with my patch the evaluation is resumed, if one value fails to evaluate, the other's can still be returned. You're absolutely right though, when one evaluation breaks, I shouldn't get a zero exit code. Now `1` is the exit code if `evalNix` fails once.

Is this ok for you now? :)
