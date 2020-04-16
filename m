From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing PHP extensions in httpd module
Date: Thu, 16 Apr 2020 20:47:20 +0000
Message-ID: <85401.c614886529@nixpkgs.nixlore.dev>
In-Reply-To: <85401@nixpkgs.nixlore.dev>
References: <85401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85401#issuecomment-614886529
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, the refactor relies on a configuration file with all the extensions to load being present and specified. For the binary, we have a wrapper that just tells PHP to look in the right folder for the config, but with the `httpd` module, it looks like that's not used, since it loads PHP as an `apxs2` extension.

The solution would probably be to inherit the config from the `php` package as the first thing put into the `php.ini` it already generates; it should be accessible as `${php}/lib/custom-php.ini`.
