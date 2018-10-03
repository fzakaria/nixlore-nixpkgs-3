From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: override files should be in /etc/firejail
Date: Wed, 03 Oct 2018 08:32:05 +0000
Message-ID: <47718.c426554422@nixpkgs.nixlore.dev>
In-Reply-To: <47718@nixpkgs.nixlore.dev>
References: <47718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47718#issuecomment-426554422
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda, just after hitting submit, I just thought of what might be the nicer option:

1. split out the ```$out/etc/firejail``` files into a separate derivation
2. have the ```programs.firejail``` module support taking a list of packages with config
3. automatically add the config from step 1
4. a mechanism to create a new derivation with overrides and add that to the list in step 2

This PR however, is obviously the easier option...
