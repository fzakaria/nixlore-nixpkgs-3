From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.flask_ldap_login: Fix build
Date: Sun, 09 Sep 2018 19:49:35 +0000
Message-ID: <46438.c419740257@nixpkgs.nixlore.dev>
In-Reply-To: <46438@nixpkgs.nixlore.dev>
References: <46438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46438#issuecomment-419740257
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could reproduce the error for python36Packages.flask_ldap_login even without sandboxing. The library is unsupported on python3. I added a commit to disable it.
@GrahamcOfBorg build python27Packages.flask_ldap_login
