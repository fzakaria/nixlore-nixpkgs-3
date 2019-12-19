From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wfuzz: init at 2.4.2
Date: Thu, 19 Dec 2019 22:17:24 +0000
Message-ID: <76058.rc360146756@nixpkgs.nixlore.dev>
In-Reply-To: <76058.rc360132102@nixpkgs.nixlore.dev>
References: <76058@nixpkgs.nixlore.dev> <76058.rc360132102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76058#discussion_r360146756
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    chardet
> +    future
> +    pycurl
> +    six
> +  ];
> +

Ah, missed that, thanks.

However, the tests require `docker` and `docker-compose`: https://github.com/xmendez/wfuzz/blob/master/.travis.yml#L12 ...
Should they be skipped?
