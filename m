From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: Fix default extraOptions
Date: Thu, 19 Dec 2019 20:51:49 +0000
Message-ID: <76054.c567671732@nixpkgs.nixlore.dev>
In-Reply-To: <76054@nixpkgs.nixlore.dev>
References: <76054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76054#issuecomment-567671732
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`escapeShellArgs` should be preferrable because it escapes things properly. If you need to pass `--buttons 45` you can do so with either `[ "--buttons" "45" ]` or `[ "--buttons=45" ]`
