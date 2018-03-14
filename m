From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s is from bootstrap tools??
Date: Wed, 14 Mar 2018 01:00:52 +0000
Message-ID: <36947.c372869736@nixpkgs.nixlore.dev>
In-Reply-To: <36947@nixpkgs.nixlore.dev>
References: <36947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36947#issuecomment-372869736
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: This is actually the reason gcc7 is broken with i686 everywhere! ("undefined refeences to `__divmoddi4` and such).

Sure enough the libgcc_s we *should* be using has that symbol, but it is missing in the one from bootstrap tools (that we manage to use instead).
