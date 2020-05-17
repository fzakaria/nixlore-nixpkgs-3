From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: clean-ups & build docs
Date: Sun, 17 May 2020 19:45:27 +0000
Message-ID: <87904.rc426297387@nixpkgs.nixlore.dev>
In-Reply-To: <87904.patch.e4a009a109f3@nixpkgs.nixlore.dev>
References: <87904@nixpkgs.nixlore.dev> <87904.patch.e4a009a109f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87904#discussion_r426297387
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch b/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch
> @@ -140,3 +140,46 @@
> [...]
> ++++ b/tests/scanner/test_shlibs.py
> +@@ -7,6 +7,30 @@ from giscanner.shlibs import resolve_from_ldd_output, sanitize_shlib_path
> + 
> + class TestLddParser(unittest.TestCase):
> + 
> ++    def test_resolve_from_ldd_output_nix(self):
> ++        output = '''\
> ++            libglib-2.0.so.0 => @nixStoreDir@/gmrf09y7sfxrr0mcx90dba7w41jj2kzk-glib-2.58.1/lib/libglib-2.0.so.0 (0x00007f0ee1b28000)

I don't think the part after `@nixStoreDir@` is stable or consistent across different architectures.
