From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python: introduce NIX_PYTHONPREFIX in order to set site.PREFIXES
Date: Sat, 14 Mar 2020 16:32:45 +0000
Message-ID: <82453.rc392600888@nixpkgs.nixlore.dev>
In-Reply-To: <82453.patch.7447fff95a4e@nixpkgs.nixlore.dev>
References: <82453@nixpkgs.nixlore.dev> <82453.patch.7447fff95a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82453#discussion_r392600888
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests/test_python.py b/pkgs/development/interpreters/python/tests/test_python.py
> @@ -35,6 +35,9 @@ def test_prefix(self):
>      def test_site_prefix(self):
>          self.assertTrue(sys.prefix in site.PREFIXES)
>  
> +        if IS_NIXENV:
> +            self.assertTrue(ENV in site.PREFIXES)

I think this is already handled. In `test_prefix` we already check if `sys.prefix == ENV`.
