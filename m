From: "pandaman64" <pandaman64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.cairocffi is broken
Date: Sat, 02 Jun 2018 10:43:53 +0000
Message-ID: <41183.c394077606@nixpkgs.nixlore.dev>
In-Reply-To: <41183@nixpkgs.nixlore.dev>
References: <41183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41183#issuecomment-394077606
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, there is another failing test remaining after the commit.
```
$ nix-build -A python3Packages.cairocffi
...a lot of lines...
../../nix/store/kxliv1nymfjw3yvrab0lp0sz6nbj065w-python3.6-cairocffi-0.8.0/lib/python3.6/site-packages/cairocffi/test_pixbuf.py . [ 92%]
x..                                                                      [100%]

=================================== FAILURES ===================================
_______________________________ test_pdf_surface _______________________________

    def test_pdf_surface():
        with temp_directory() as tempdir:
            filename = os.path.join(tempdir, 'foo.pdf')
            filename_bytes = filename.encode(sys.getfilesystemencoding())
            file_obj = io.BytesIO()
            for target in [filename, filename_bytes, file_obj, None]:
                surface = PDFSurface(target, 123, 432)
                surface.finish()
            with open(filename, 'rb') as fd:
                assert fd.read().startswith(b'%PDF')
            with open(filename_bytes, 'rb') as fd:
                assert fd.read().startswith(b'%PDF')
            pdf_bytes = file_obj.getvalue()
            assert pdf_bytes.startswith(b'%PDF')
            assert b'/MediaBox [ 0 0 123 432 ]' in pdf_bytes
>           assert pdf_bytes.count(b'/Type /Page\n') == 1
E           AssertionError: assert 0 == 1
E            +  where 0 = <built-in method count of bytes object at 0xa5d6b0>(b'/Type /Page\n')
E            +    where <built-in method count of bytes object at 0xa5d6b0> = b'%PDF-1.5\n%\xb5\xed\xae\xfb\n4 0 obj\n<< /Length 5 0 R\n   /Filter /FlateDecode\n>>\nstream\nx\x9c3T0\x00B]C abl\xa4...000444 00000 n \n0000000555 00000 n \ntrailer\n<< /Size 8\n   /Root 7 0 R\n   /Info 6 0 R\n>>\nstartxref\n607\n%%EOF\n'.count

/nix/store/kxliv1nymfjw3yvrab0lp0sz6nbj065w-python3.6-cairocffi-0.8.0/lib/python3.6/site-packages/cairocffi/test_cairo.py:295: AssertionError
========== 1 failed, 40 passed, 1 skipped, 1 xfailed in 0.38 seconds ===========
builder for '/nix/store/7v7pklw0iqglnl6wb4ycmr1c4mx92hx0-python3.6-cairocffi-0.8.0.drv' failed with exit code 1
```
