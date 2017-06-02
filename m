From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: fix php plugin build
Date: Fri, 02 Jun 2017 16:49:53 +0000
Message-ID: <26290.c305848190@nixpkgs.nixlore.dev>
In-Reply-To: <26290@nixpkgs.nixlore.dev>
References: <26290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26290#issuecomment-305848190
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Unfortunatly `inputs = [ php-embed ] ++ php-embed.nativeBuildInputs;` still gives the same error as before.

`inputs = [ php-embed ] ++ php-embed.buildInputs;` works and it even leads to the exact same hash as `inputs = [ php-embed php-embed.buildInputs ];`
