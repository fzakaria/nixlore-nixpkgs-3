From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx module: fails to generate config containing non ascii characters
Date: Thu, 16 Feb 2017 21:38:49 +0000
Message-ID: <22883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22883
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
German Umlaut in supplied verbatim nginx config causes build to fail.
Issue introduced with commit e362a3d5c94ba379d428fbd2cc40470719a61556 (@Baughn)
```
these derivations will be built:
  /nix/store/8j94mkvz2ixcnwpd2sxka59jv3ykcmxi-nginx.conf.drv
  /nix/store/p60wl0b03w8bh8fhpqpfv4m2syfq4f4l-unit-script.drv
  /nix/store/b9sznpl8jv76fd6m49hay88yj8y2187c-unit-nginx.service.drv
  /nix/store/d5z88mx4am95sywc0bgrpgsi3sy1wksf-system-units.drv
  /nix/store/6zh9jbr7k8yyqsza7p3invz205a51xca-etc.drv
  /nix/store/pfdibp71jpm0rp8al52rnggb33kwhini-nixos-system-unnamed-17.03pre-git.drv
  /nix/store/jxchka3kalga7nzgmq75d2256ypagiyg-azure-image.drv
building path(s) ‘/nix/store/dsdjiyk6sggbgy3v7x5kw0qxibh2248q-nginx.conf’
Traceback (most recent call last):
  File "/nix/store/3f5x8q6j7a6cs78wzw3bidc97xvpmp6j-nginx-config-formatter-2016-06-16/bin/nginxfmt", line 104, in <module>
    original_file_content = config_file.read()
  File "/nix/store/plg35wicknz82iijqwc742803f8y3wva-python3-3.5.3/lib/python3.5/encodings/ascii.py", line 26, in decode
    return codecs.ascii_decode(input, self.errors)[0]
UnicodeDecodeError: 'ascii' codec can't decode byte 0xc3 in position 2781: ordinal not in range(128)
builder for ‘/nix/store/8j94mkvz2ixcnwpd2sxka59jv3ykcmxi-nginx.conf.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/b9sznpl8jv76fd6m49hay88yj8y2187c-unit-nginx.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/d5z88mx4am95sywc0bgrpgsi3sy1wksf-system-units.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6zh9jbr7k8yyqsza7p3invz205a51xca-etc.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/pfdibp71jpm0rp8al52rnggb33kwhini-nixos-system-unnamed-17.03pre-git.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/jxchka3kalga7nzgmq75d2256ypagiyg-azure-image.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/jxchka3kalga7nzgmq75d2256ypagiyg-azure-image.drv’ failed

```
### Steps to reproduce
```
      services.nginx.config = ''
        http {
            server {
                listen 80 default_server;
                server_name example.com;

                # redirect auf https://www....
                location / {
                  return 301 https://www.example.com$request_uri;
                }

                # Statusseite für Monitoring freigeben
                # line above contains german umlaut causing problems
                location /nginx_status {
                  stub_status on;
                  access_log off;
                  allow 127.0.0.1;
                  deny all;
                }
            }
        }
      '';
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22883
