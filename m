From: "rawkode" <rawkode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rscue: init at 0.18.0
Date: Wed, 23 Dec 2026 15:46:07 +0000
Message-ID: <605126.c7998867134@nixpkgs.nixlore.dev>
In-Reply-To: <605126@nixpkgs.nixlore.dev>
References: <605126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605126#issuecomment-7998867134
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223154607.i-zqNpg2VeHgUP6nokJkmphjwHeXl7_B-6Y8ZCOu7tM@z>

Sorry, that was unclear! rscue has moved to cuenv/cuenv, under crates/rscue, and I've just released it from there as rscue/0.18.0. Could you switch src to that tag and limit the tests to the rscue-* crates? The postPatch shouldn't be needed any more.

A few other things while you're there:

• version can now be plain 0.18.0
• license should be OR [ asl20 mit ]
• doInstallCheck has nothing to run; adding versionCheckHook with versionCheckProgramArg = "version" should fix that
• updateScript needs --version-regex=rscue/(.*) so it ignores cuenv's own tags
• the checkFlags skip can go too, since that test now handles the sandbox

Happy to re-review once that's in, and thanks for packaging it!

Also happy to be added as a maintainer and help keep it up to date.
