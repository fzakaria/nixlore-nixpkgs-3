From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: fix kernel config options
Date: Fri, 29 May 2020 12:21:41 +0000
Message-ID: <88946.c635942772@nixpkgs.nixlore.dev>
In-Reply-To: <88946@nixpkgs.nixlore.dev>
References: <88946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88946#issuecomment-635942772
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu Assuming I understood you correctly, that sounds like something that should be fixed (probably in another PR), i.e., that config options passed in as `structuredExtraConfig` take precedence over those in `common-config.nix` and (possibly) those from kernel patches, rather than (for instance) `yes` always taking precedence over `no`.

It would probably be good to reuse the existing option overriding mechanism (with priorities) and to make sure all options defined with the highest priority have the same value.
